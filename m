From: "Stefan Hojer" <mail@stefanhojer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vendir: fix version number in binary
Date: Mon, 01 Apr 2024 19:13:53 +0000
Message-ID: <300769.patch.50af023d028f@nixpkgs.nixlore.dev>
In-Reply-To: <300769@nixpkgs.nixlore.dev>
References: <300769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300769/commits/50af023d028f15a3010742b263af89d83ad46b65
X-GitHub-Login: hojerst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is needed, so `minimumRequiredVersion` of vendir.yml works as
expected.
---
 pkgs/development/tools/vendir/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/vendir/default.nix b/pkgs/development/tools/vendir/default.nix
index d7be7022a9d8..8d3a0668cf33 100644
--- a/pkgs/development/tools/vendir/default.nix
+++ b/pkgs/development/tools/vendir/default.nix
@@ -15,6 +15,10 @@ buildGoModule rec {
 
   subPackages = [ "cmd/vendir" ];
 
+  ldflags = [
+    "-X carvel.dev/vendir/pkg/vendir/version.Version=${version}"
+  ];
+
   meta = with lib; {
     description = "CLI tool to vendor portions of git repos, github releases, helm charts, docker image contents, etc. declaratively";
     mainProgram = "vendir";
