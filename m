From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paxctl: remove setup hook
Date: Sat, 19 Oct 2024 04:34:59 +0000
Message-ID: <349693.patch.bc3e365f83e6@nixpkgs.nixlore.dev>
In-Reply-To: <349693@nixpkgs.nixlore.dev>
References: <349693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349693/commits/bc3e365f83e688cbe789182d7263a68c57b52c0c
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only contained the `paxmark` function, which was a nonstandard abstraction for the `paxctl` command.

Closes #341722
---
 pkgs/os-specific/linux/paxctl/default.nix   | 2 --
 pkgs/os-specific/linux/paxctl/setup-hook.sh | 8 --------
 2 files changed, 10 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/paxctl/setup-hook.sh

diff --git a/pkgs/os-specific/linux/paxctl/default.nix b/pkgs/os-specific/linux/paxctl/default.nix
index e15b17378d9e..bdddcacf195f 100644
--- a/pkgs/os-specific/linux/paxctl/default.nix
+++ b/pkgs/os-specific/linux/paxctl/default.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation rec {
     "MANDIR=share/man/man1"
   ];
 
-  setupHook = ./setup-hook.sh;
-
   meta = with lib; {
     description = "Tool for controlling PaX flags on a per binary basis";
     mainProgram = "paxctl";
diff --git a/pkgs/os-specific/linux/paxctl/setup-hook.sh b/pkgs/os-specific/linux/paxctl/setup-hook.sh
deleted file mode 100644
index 11a6bb9910f9..000000000000
--- a/pkgs/os-specific/linux/paxctl/setup-hook.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-# PaX-mark binaries.
-paxmark() {
-    local flags="$1"
-    shift
-
-    paxctl -c "$@"
-    paxctl -zex -${flags} "$@"
-}
