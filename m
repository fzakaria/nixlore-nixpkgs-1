From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cosh: version bump, use unstableGitUpdater, add mainProgram.
Date: Thu, 22 Feb 2024 00:07:06 +0000
Message-ID: <290513.patch.4f049dd1fdee@nixpkgs.nixlore.dev>
In-Reply-To: <290513@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513/commits/4f049dd1fdee4ca09807f228e45b33455b66234c
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosh/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
index c36058892f8a..06d088546486 100644
--- a/pkgs/by-name/co/cosh/package.nix
+++ b/pkgs/by-name/co/cosh/package.nix
@@ -1,19 +1,19 @@
 { lib
 , stdenv
 , rustPlatform
-, rustc
 , fetchFromGitHub
 , openssl
 , pkg-config
+, unstableGitUpdater
 }:
 rustPlatform.buildRustPackage rec {
   pname = "cosh";
-  version = "0.1-unstable-2024-01-27";
+  version = "unstable-2024-02-23";
   src = fetchFromGitHub {
     repo = "cosh";
     owner = "tomhrr";
-    rev = "540d3b99908dc2603887f64e288ac18b7f53cb37";
-    hash = "sha256-O+DnXMFVHgPBQcuOmvtyMKEYYwCC9fFY594pEWgU2HM=";
+    rev = "e13702dc77c63dc91df305d2abf5bbdd87809781";
+    hash = "sha256-4zsTK2kAELM/A3WEob9MDt++wowFhrDJwPEtR9QZ4oU=";
   };
 
   # the tests try to read /etc/localtime which is unavailable under the sandbox
@@ -40,11 +40,14 @@ rustPlatform.buildRustPackage rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater {};
+
   meta = with lib; {
     homepage = "https://github.com/tomhrr/cosh";
     description = "A concatenative command-line shell written in Rust";
     license = licenses.bsd3;
     maintainers = with maintainers; [ binarycat ];
     platforms = platforms.linux;
+    mainProgram = "cosh";
   };
 }
