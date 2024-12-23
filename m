From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] timeshift: Fix GCC 14 build
Date: Mon, 23 Dec 2024 15:21:37 +0000
Message-ID: <367668.patch.f08e95b16f4e@nixpkgs.nixlore.dev>
In-Reply-To: <367668@nixpkgs.nixlore.dev>
References: <367668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367668/commits/f08e95b16f4ef9ec022ca691137766b57fa989df
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TeeJee.Process.c:1134:9: error: implicit declaration of function 'kill'
---
 pkgs/applications/backup/timeshift/unwrapped.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
index 3fbaed4b21be..ebc37cfe55ff 100644
--- a/pkgs/applications/backup/timeshift/unwrapped.nix
+++ b/pkgs/applications/backup/timeshift/unwrapped.nix
@@ -57,6 +57,10 @@ stdenv.mkDerivation rec {
     xapp
   ];
 
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
   meta = with lib; {
     description = "System restore tool for Linux";
     longDescription = ''
