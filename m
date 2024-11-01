From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: Fixups
Date: Fri, 01 Nov 2024 15:50:24 +0000
Message-ID: <350820.rc1825981505@nixpkgs.nixlore.dev>
In-Reply-To: <350820.rc1815314844@nixpkgs.nixlore.dev>
References: <350820@nixpkgs.nixlore.dev> <350820.rc1815314844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350820#discussion_r1825981505
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/update.py b/pkgs/by-name/ed/edopro/update.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#! nix-shell -i python -p nix-prefetch-github python3Packages.githubkit
> +#! nix-shell -i python -p nix-prefetch-github nix-prefetch-scripts python3Packages.githubkit

From the OP:

> - Fix the update script. `nix-prefetch-github` was erroring out about missing `nix-prefetch-git` / `nix-prefetch-url` / `nix-build`, adding `nix-prefetch-scripts` fixed it.

Running the script the way an automatic update would be attempted was failing:
```
$ env NIX_PATH=nixpkgs=$PWD nix-shell maintainers/scripts/update.nix --argstr package edopro

Going to be running update for following packages:
 - edopro-application-40.1.0

Press Enter key to continue...

Running update for:
 - edopro-application-40.1.0: UPDATING ...
 - edopro-application-40.1.0: ERROR
 
 --- SHOWING ERROR LOG FOR edopro-application-40.1.0 ----------------------
 
 [...]

Traceback (most recent call last):
  File "/home/puna/Development/nixpkgs/pkgs/by-name/ed/edopro/update.py", line 59, in <module>
    edopro_hash = get_hash("edo9300", "edopro", edopro.commit.sha)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/puna/Development/nixpkgs/pkgs/by-name/ed/edopro/update.py", line 54, in get_hash
    out_json = json.loads(out.stdout.decode())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/json/__init__.py", line 346, in loads
    return _default_decoder.decode(s)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/json/decoder.py", line 337, in decode
    obj, end = self.raw_decode(s, idx=_w(s, 0).end())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/json/decoder.py", line 355, in raw_decode
    raise JSONDecodeError("Expecting value", s, err.value) from None
json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
```
And printing `out.stderr.decode()` to `stderr` revealed the following error:
```
Prefetch failed: Unable to calculate hash sum. nix-prefetch-github failed to calculate a sha256 hash for the requested github repository. Do you have nix-prefetch-git, nix-prefetch-url and nix-build in your PATH?
```
But I *think* it was working fine when I tried to rebase this on master… before `githubkit` stopped working due to me running the script too much & getting hit with a `githubkit.exception.PrimaryRateLimitExceeded`.

I'll just drop this again for now. If it comes up again, it'll re-submit this in another PR.
