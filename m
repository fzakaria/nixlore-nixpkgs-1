From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k0sctl: add changelog to meta
Date: Fri, 18 Oct 2024 18:39:00 +0000
Message-ID: <349595.patch.edd26492c9ad@nixpkgs.nixlore.dev>
In-Reply-To: <349595@nixpkgs.nixlore.dev>
References: <349595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349595/commits/edd26492c9ad1ed5326bf32f111eb0e81b0d3439
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- minor refactoring
---
 .../networking/cluster/k0sctl/default.nix             | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k0sctl/default.nix b/pkgs/applications/networking/cluster/k0sctl/default.nix
index 94667e40d3a4..9e437398315b 100644
--- a/pkgs/applications/networking/cluster/k0sctl/default.nix
+++ b/pkgs/applications/networking/cluster/k0sctl/default.nix
@@ -12,8 +12,8 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "k0sproject";
-    repo = pname;
-    rev = "v${version}";
+    repo = "k0sctl";
+    rev = "refs/tags/v${version}";
     hash = "sha256-86MLQdXc10bvDFeq3ImD19ytjVPVD19eJzicIo6oJZc=";
   };
 
@@ -22,9 +22,9 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/k0sproject/k0sctl/version.Environment=production"
-    "-X github.com/carlmjohnson/versioninfo.Version=v${version}" # Doesn't work currently: https://github.com/carlmjohnson/versioninfo/discussions/12
-    "-X github.com/carlmjohnson/versioninfo.Revision=v${version}"
+    "-X=github.com/k0sproject/k0sctl/version.Environment=production"
+    "-X=github.com/carlmjohnson/versioninfo.Version=v${version}" # Doesn't work currently: https://github.com/carlmjohnson/versioninfo/discussions/12
+    "-X=github.com/carlmjohnson/versioninfo.Revision=v${version}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -46,6 +46,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Bootstrapping and management tool for k0s clusters";
     homepage = "https://k0sproject.io/";
+    changelog = "https://github.com/k0sproject/k0sctl/releases/tag/v${version}";
     license = licenses.asl20;
     mainProgram = "k0sctl";
     maintainers = with maintainers; [ nickcao qjoly ];
