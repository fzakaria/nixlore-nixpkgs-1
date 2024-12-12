From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nixos-rebuild-ng: add "Breaking changes" section
Date: Thu, 12 Dec 2024 19:41:11 +0000
Message-ID: <364698.patch.b1203ae015f8@nixpkgs.nixlore.dev>
In-Reply-To: <364698@nixpkgs.nixlore.dev>
References: <364698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364698/commits/b1203ae015f84805f73b5824d557faae96c98826
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/README.md | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
index 0bf680f0cced..f6aa75a12b35 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/README.md
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
@@ -101,6 +101,47 @@ ruff check --fix .
 ruff format .
 ```
 
+## Breaking changes
+
+While `nixos-rebuild-ng` tries to be as much of a clone of the original as
+possible, there are still some breaking changes that were done in other to
+improve the user experience. If they break your workflow in some way that is
+not possible to fix, please open an issue and we can discuss a solution.
+
+- For `--build-host` and `--target-host`, `nixos-rebuild-ng` does not allocate
+  a pseudo-TTY via SSH (e.g.: `ssh -t`) anymore. The reason for this is because
+  pseudo-TTY breaks some expectations from SSH, like it mangles stdout and
+  stderr, and can
+  [break terminal output](https://github.com/NixOS/nixpkgs/issues/336967) in
+  some situations.
+  The issue is that `sudo` needs a TTY to ask for password, otherwise it will
+  fail. The solution for this is a new flag, `--ask-sudo-password`, that when
+  used with `--target-host` (`--build-host` doesn't need `sudo`), will ask for
+  the `sudo` password for the target host using Python's
+  [getpass](https://docs.python.org/3/library/getpass.html) and forward it to
+  every `sudo` request. Keep in mind that there is no check, so if you type
+  your password wrong, it will fail during activation (this can be improved
+  though)
+- When `--build-host` and `--target-host` is used together, we will use `nix
+  copy` (or 2 `nix-copy-closure` if you're using Nix <2.18) instead of SSH'ing
+  to build host and using `nix-copy-closure --to target-host`. The reason for
+  this is documented in PR
+  [#364698](https://github.com/NixOS/nixpkgs/pull/364698). If you do need the
+  previous behavior, you can simulate it using `ssh build-host --
+  nixos-rebuild-ng switch --target-host target-host`. If that is not the case,
+  please open an issue
+- We do some additional validation of flags, like exiting with an error when
+  `--build-host` or `--target-host` is used with `repl`, since the user could
+  assume that the `repl` would be run remotely while it always run the local
+  machine. `nixos-rebuild` silently ignored those flags, so this
+  [may cause some issues](https://github.com/NixOS/nixpkgs/pull/363922) for
+  wrappers
+- For now we are not supporting `build-vm` or `build-vm-with-bootloader` with
+  `--build-host` anymore. Support for this should be easy to add if you have
+  a use case, the only reason is that this is not supported is because in the
+  original the result would not be symlinked in the current directory, making
+  it kind useless (unless you looked at the result in `/nix/store`)
+
 ## Caveats
 
 - Bugs in the profile manipulation can cause corruption of your profile that
