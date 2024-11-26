From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] armitage: pin to Gradle 8
Date: Tue, 26 Nov 2024 03:02:06 +0000
Message-ID: <359177.patch.33c8fa3a3c89@nixpkgs.nixlore.dev>
In-Reply-To: <359177@nixpkgs.nixlore.dev>
References: <359177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359177/commits/33c8fa3a3c89348301165852116b44fbeed76777
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/armitage/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/armitage/package.nix b/pkgs/by-name/ar/armitage/package.nix
index 0fc8455b4f87..a77d9bb9e08a 100644
--- a/pkgs/by-name/ar/armitage/package.nix
+++ b/pkgs/by-name/ar/armitage/package.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , fetchFromGitHub
 , jdk11
-, gradle
+, gradle_8
 , metasploit
 , makeWrapper
 , makeDesktopItem
@@ -47,6 +47,9 @@ let
     ./gradle-8.patch
   ];
 
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
+
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname version src patches;
