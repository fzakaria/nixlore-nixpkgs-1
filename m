From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] signald: pin to Gradle 8
Date: Tue, 26 Nov 2024 03:01:59 +0000
Message-ID: <359177.patch.89079b37ec19@nixpkgs.nixlore.dev>
In-Reply-To: <359177@nixpkgs.nixlore.dev>
References: <359177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359177/commits/89079b37ec19258fb2a8eb2aa6e33e7bd042075c
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signald/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/signald/package.nix b/pkgs/by-name/si/signald/package.nix
index acadc87d9a3d..47d79cd88b6d 100644
--- a/pkgs/by-name/si/signald/package.nix
+++ b/pkgs/by-name/si/signald/package.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitLab, jdk17_headless, coreutils, findutils, gnused,
-gradle, git, makeWrapper, jre_minimal
+gradle_8, git, makeWrapper, jre_minimal
 }:
 
 let
@@ -32,6 +32,9 @@ let
     ];
   };
 
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
+
 in stdenv.mkDerivation {
   inherit pname src version;
 
