From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] javaPackages: remove path interpolation syntax
Date: Sat, 12 Apr 2025 11:28:43 +0000
Message-ID: <398119.patch.a653ffe425ad@nixpkgs.nixlore.dev>
In-Reply-To: <398119@nixpkgs.nixlore.dev>
References: <398119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398119/commits/a653ffe425ad7fca3ea0039bdd5c33f705e8fa48
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Path interpolation is not supported in the minimum Nix version nixpkgs
maintains support for.
---
 pkgs/top-level/java-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 1b2c7126781a..a08cb4a55c7a 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -33,7 +33,7 @@ with pkgs;
               headless = mergeMetaPlatforms openjdkLinuxHeadless openjdkDarwin;
             };
           openjdkLinuxHeadless = openjdkLinux.override { headless = true; };
-          openjdkDarwin = (callPackage ../development/compilers/zulu/${featureVersion}.nix { }) // {
+          openjdkDarwin = (callPackage (../development/compilers/zulu + "/${featureVersion}.nix") { }) // {
             headless = mergeMetaPlatforms openjdkDarwin openjdkLinuxHeadless;
           };
         in
