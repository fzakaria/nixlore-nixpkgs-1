From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 18.2.4 -> 19.2.0
Date: Thu, 03 Oct 2024 10:20:18 +0000
Message-ID: <344993.c2391046329@nixpkgs.nixlore.dev>
In-Reply-To: <344993@nixpkgs.nixlore.dev>
References: <344993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344993#issuecomment-2391046329
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build currently failing with:
>
> ```
> ERROR: Could not find a version that satisfies the requirement MarkupSafe<2.2,>=2.1.3 (from versions: none)
> ERROR: No matching distribution found for MarkupSafe<2.2,>=2.1.3
> ```
>
> even though I've added `markupsafe` to the Python dependencies.
>
> Help would be appreciated here!

For context: this only fails when running network-sandboxed since apparently the build tries to use pip to fetch the missing dependencies otherwise.
For me this happens at about 28% of the build, and running the build sandboxed but with network (`nix develop` shenanigans) it seems to properly succeed in building, so other than the build being untested this seems to be the only (**build-related**) blocker for now.

Specifically in `buildPhase` running `make cephadm/fast` triggers the following:
```text
subprocess.CalledProcessError: Command '['/tmp/nix-shell.2QS9tw/tmpsy4gva1k.cephadm.build/deps/_venv_/bin/python3.11', '-m', 'pip', 'install', '--target', PosixPath('/tmp/nix-shell.2QS9tw/tmpsy4gva1k.cephadm.build/deps'), '--no-binary', ':all:', 'MarkupSafe >= 2.1.3, <2.2', 'Jinja2 >= 3.1.2, <3.2']' returned non-zero exit status 1.
```
There's a bit to unpack here, first of all, the cephadm build really *does* create a venv of its own, for which [it even tries to update pip](https://github.com/ceph/ceph/blob/d416587cb86ee3b4eb1c14a91792439e85d82a8a/src/cephadm/build.py#L352) and has to run into a timeout in our network sandbox which takes from about 28% of the build to 33% for me, at which point it starts installing which hard fails.
The problem here is that the `--target` flag seems to override something; running the same command without the `--target` and its parameter will instantly succeed, however with it set the build seemingly cannot find the already installed dependencies, trying to forcefully pull them off the internet:
```console
% /tmp/venv/bin/pip3 install --no-binary :all: 'MarkupSafe >= 2.1.3, <2.2' 'Jinja2 >= 3.1.2, <3.2'
Requirement already satisfied: MarkupSafe<2.2,>=2.1.3 in /nix/store/80q52sm7qpipy5c5i28f9jz7d59a3vbf-python3-3.11.9-env/lib/python3.11/site-packages (2.1.5)
Requirement already satisfied: Jinja2<3.2,>=3.1.2 in /nix/store/80q52sm7qpipy5c5i28f9jz7d59a3vbf-python3-3.11.9-env/lib/python3.11/site-packages (3.1.4)
% /tmp/venv/bin/pip3 install --target /tmp/deps --no-binary :all: 'MarkupSafe >= 2.1.3, <2.2' 'Jinja2 >= 3.1.2, <3.2'
WARNING: Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7fffe7ac8ad0>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/markupsafe/
^CERROR: Operation cancelled by user
```
I don't know how to "fix" what upstream implemented here for a sandboxed use-case, however we *can* just disable the entire thing.
There *is* an option to disable this, which was [added in a later commit](https://github.com/ceph/ceph/commit/3398d2318ff24701de35bc945b5ca8f5204339b5), which seems to work fine on my end, ~~currently kicking off the build again~~ *with both the build as well as the tests succeeding*:
```patch
diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 3f636e4e702d..3e1a5810a7ce 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -439,6 +439,9 @@ in rec {
       "-DWITH_SYSTEM_UTF8PROC:BOOL=ON"
       "-DWITH_SYSTEM_ZSTD:BOOL=ON"

+      # Use our own python libraries too
+      "-DCEPHADM_BUNDLED_DEPENDENCIES=none"
+
       # TODO breaks with sandbox, tries to download stuff with npm
       "-DWITH_MGR_DASHBOARD_FRONTEND:BOOL=OFF"
       # WITH_XFS has been set default ON from Ceph 16, keeping it optional in nixpkgs for now
```
*Edit*: on second thought, not using any bundled dependencies seems to be the proper choice for Nix anyway so.… I guess the entire prelude about the default mode for the cephadm build is kinda pointless. I consider the workaround of that patch there to be the less of a workaround and more of a "this is how it's intended to work on Nix".
