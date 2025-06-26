From: "Andreas Fehn" <fehnomenal@fehn.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prisma,prisma-engines: 6.7.0 -> 6.10.1
Date: Thu, 26 Jun 2025 22:50:50 +0000
Message-ID: <420364.patch.0cb7224dc0d2@nixpkgs.nixlore.dev>
In-Reply-To: <420364@nixpkgs.nixlore.dev>
References: <420364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420364/commits/0cb7224dc0d2c0d882e2533907e44f9169b1ce4b
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prisma-engines/package.nix | 6 +++---
 pkgs/by-name/pr/prisma/package.nix         | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/prisma-engines/package.nix b/pkgs/by-name/pr/prisma-engines/package.nix
index 9e7f036ee8e6..bb8820da753c 100644
--- a/pkgs/by-name/pr/prisma-engines/package.nix
+++ b/pkgs/by-name/pr/prisma-engines/package.nix
@@ -13,17 +13,17 @@
 # function correctly.
 rustPlatform.buildRustPackage rec {
   pname = "prisma-engines";
-  version = "6.7.0";
+  version = "6.10.1";
 
   src = fetchFromGitHub {
     owner = "prisma";
     repo = "prisma-engines";
     rev = version;
-    hash = "sha256-Ty8BqWjZluU6a5xhSAVb2VoTVY91UUj6zoVXMKeLO4o=";
+    hash = "sha256-HYZEJ0BopIBv84AOAIFpcT2CktAM2STxvr5+2qf/0bU=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-HjDoWa/JE6izUd+hmWVI1Yy3cTBlMcvD9ANsvqAoHBI=";
+  cargoHash = "sha256-o5gPEUlvQeREjyuqHLhdoQirRDs1f4EGzLj5MT9gDjk=";
 
   # Use system openssl.
   OPENSSL_NO_VENDOR = 1;
diff --git a/pkgs/by-name/pr/prisma/package.nix b/pkgs/by-name/pr/prisma/package.nix
index d82d9a8fa5ff..4ef07c41dc48 100644
--- a/pkgs/by-name/pr/prisma/package.nix
+++ b/pkgs/by-name/pr/prisma/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prisma";
-  version = "6.7.0";
+  version = "6.10.1";
 
   src = fetchFromGitHub {
     owner = "prisma";
     repo = "prisma";
     rev = finalAttrs.version;
-    hash = "sha256-ts7HvQbbBFzLRr7uamo95rDnJuDHsAu2CE/pKkJwcX4=";
+    hash = "sha256-s2Ro2usPXtpJqIwq2annDTJv4yy0stboE2zTa4XJDF8=";
   };
 
   nativeBuildInputs = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-dhEpn0oaqZqeiRMfcSiaqhud/RsKd6Wm5RR5iyQp1I8=";
+    hash = "sha256-efHWxkOj/QLjR9OEf5ARgXQ8VI6vmM7IfsaO43yEPqc=";
   };
 
   patchPhase = ''
