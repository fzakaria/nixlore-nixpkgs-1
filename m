From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signald: set jdkOnBuild
Date: Sun, 18 May 2025 19:37:03 +0000
Message-ID: <408479.patch.190ce8ef0f83@nixpkgs.nixlore.dev>
In-Reply-To: <408479@nixpkgs.nixlore.dev>
References: <408479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408479/commits/190ce8ef0f8307590e4a4d9fd6ef0d6e8745b181
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required if the building jdk is a different version than what is default
which is now 21.

(cherry picked from commit 4541097f6767c015679a2df3135b20f16a742d42)
---
 pkgs/by-name/si/signald/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/signald/package.nix b/pkgs/by-name/si/signald/package.nix
index 7b5a2e99025d..cc632ad2865c 100644
--- a/pkgs/by-name/si/signald/package.nix
+++ b/pkgs/by-name/si/signald/package.nix
@@ -25,6 +25,7 @@ let
 
   jre' = jre_minimal.override {
     jdk = jdk17_headless;
+    jdkOnBuild = jdk17_headless;
     # from https://gitlab.com/signald/signald/-/blob/0.23.0/build.gradle#L173
     modules = [
       "java.base"
