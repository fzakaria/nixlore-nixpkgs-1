From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system-path.nix: omit pkgs.netcat if it will fail to build
Date: Sun, 21 Jan 2024 01:50:21 +0000
Message-ID: <282461.patch.d0e47dba2a68@nixpkgs.nixlore.dev>
In-Reply-To: <282461@nixpkgs.nixlore.dev>
References: <282461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282461/commits/d0e47dba2a689c8eaf912a9ecc98ea86018bf11c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openbsd-netcat (aka pkgs.netcat) is part of libressl, which does not
build on powerpc64le-linux.  Therefore, we must omit it from the
default system path.

We should consider using gnu-netcat instead, since libressl is
teetering on the edge of being unmaintained.
---
 nixos/modules/config/system-path.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index 71274ea8999f..9d9e52210541 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -30,7 +30,9 @@ let
       pkgs.less
       pkgs.libcap
       pkgs.ncurses
+    ] ++ lib.optionals (lib.meta.availableOn pkgs.stdenv.hostPlatform pkgs.netcat) [
       pkgs.netcat
+    ] ++ [
       config.programs.ssh.package
       pkgs.mkpasswd
       pkgs.procps
