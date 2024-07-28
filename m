From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hiredis: fix cross compilation
Date: Sun, 28 Jul 2024 16:01:30 +0000
Message-ID: <330681.patch.15fd5fb7e94d@nixpkgs.nixlore.dev>
In-Reply-To: <330681@nixpkgs.nixlore.dev>
References: <330681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330681/commits/15fd5fb7e94dabe9335b50fa7e353352bfd0dbec
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hiredis/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hiredis/default.nix b/pkgs/development/libraries/hiredis/default.nix
index fe9442b7d80d..68c2dc209514 100644
--- a/pkgs/development/libraries/hiredis/default.nix
+++ b/pkgs/development/libraries/hiredis/default.nix
@@ -3,7 +3,6 @@
 stdenv.mkDerivation rec {
   pname = "hiredis";
   version = "1.2.0";
-  nativeBuildInputs = [openssl];
 
   src = fetchFromGitHub {
     owner = "redis";
@@ -12,6 +11,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-ZxUITm3OcbERcvaNqGQU46bEfV+jN6safPalG0TVfBg=";
   };
 
+  buildInputs = [
+    openssl
+  ];
+
   PREFIX = "\${out}";
   USE_SSL = 1;
 
