From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pv-migrate: use tag in src, do not use src in other places
Date: Thu, 26 Dec 2024 03:22:30 +0000
Message-ID: <368244.patch.26ec4029576e@nixpkgs.nixlore.dev>
In-Reply-To: <368244@nixpkgs.nixlore.dev>
References: <368244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368244/commits/26ec4029576e682723f7f1e5a9eda8c804aa28c4
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/pv/pv-migrate/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pv/pv-migrate/package.nix b/pkgs/by-name/pv/pv-migrate/package.nix
index b1d3f8786d6c..8d78ef3882d0 100644
--- a/pkgs/by-name/pv/pv-migrate/package.nix
+++ b/pkgs/by-name/pv/pv-migrate/package.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "utkuozdemir";
     repo = pname;
-    rev = "v${version}";
+    tag = "v${version}";
     sha256 = "sha256-QD/yacQOII1AS9VHB/2cTgoxLioyKYoROSizkHooX9w=";
   };
 
@@ -24,7 +24,7 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X main.version=v${version}"
-    "-X main.commit=${src.rev}"
+    "-X main.commit=v${version}"
     "-X main.date=1970-01-01-00:00:01"
   ];
 
@@ -39,12 +39,12 @@ buildGoModule rec {
       --zsh <($out/bin/pv-migrate completion zsh)
   '';
 
-  meta = with lib; {
-    description = "CLI tool to easily migrate Kubernetes persistent volumes";
+  meta = {
     mainProgram = "pv-migrate";
+    description = "CLI tool to easily migrate Kubernetes persistent volumes";
     homepage = "https://github.com/utkuozdemir/pv-migrate";
-    changelog = "https://github.com/utkuozdemir/pv-migrate/releases/tag/${version}";
-    license = licenses.afl20;
+    changelog = "https://github.com/utkuozdemir/pv-migrate/releases/tag/v${version}";
+    license = lib.licenses.afl20;
     maintainers = with lib.maintainers; [
       ivankovnatsky
       qjoly
