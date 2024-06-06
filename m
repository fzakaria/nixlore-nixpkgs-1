From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] procps: use systemdLibs instead of full systemd
Date: Thu, 06 Jun 2024 05:29:01 +0000
Message-ID: <317651.patch.ab8001f387a6@nixpkgs.nixlore.dev>
In-Reply-To: <317651@nixpkgs.nixlore.dev>
References: <317651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317651/commits/ab8001f387a6ff416d2f685666e5eadd54d1e3e4
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build on Darwin.
---
 pkgs/os-specific/linux/procps-ng/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
index e4d245fdc7ce..41dcc7902d2a 100644
--- a/pkgs/os-specific/linux/procps-ng/default.nix
+++ b/pkgs/os-specific/linux/procps-ng/default.nix
@@ -7,8 +7,8 @@
 
   # `ps` with systemd support is able to properly report different
   # attributes like unit name, so we want to have it on linux.
-, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
-, systemd
+, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs
+, systemdLibs
 
   # procps is mostly Linux-only. Most commands require a running Linux
   # system (or very similar like that found in Cygwin). The one
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [ ncurses ]
-    ++ lib.optional withSystemd systemd;
+    ++ lib.optional withSystemd systemdLibs;
   nativeBuildInputs = [ pkg-config ];
 
   makeFlags = [ "usrbin_execdir=$(out)/bin" ]
