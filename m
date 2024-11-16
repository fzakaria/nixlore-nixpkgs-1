From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafana-reporter: fix build by creating mod file
Date: Sat, 16 Nov 2024 08:30:11 +0000
Message-ID: <356400.patch.444a4c09adaf@nixpkgs.nixlore.dev>
In-Reply-To: <356400@nixpkgs.nixlore.dev>
References: <356400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356400/commits/444a4c09adaf123dd3809243886244bb24add380
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a802b225640e048361ee4835ad8263715718bcc5)
---
 pkgs/by-name/gr/grafana-reporter/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-reporter/package.nix b/pkgs/by-name/gr/grafana-reporter/package.nix
index c7cb567d5722..3001b60b9ade 100644
--- a/pkgs/by-name/gr/grafana-reporter/package.nix
+++ b/pkgs/by-name/gr/grafana-reporter/package.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, fetchpatch2
 , tetex
 , makeWrapper
 }:
@@ -17,20 +18,21 @@ buildGoModule rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  vendorHash = null;
+  vendorHash = "sha256-QlNOx2jm1LVz066t9khppf//T5c9z3YUrSOr6qzbUzI=";
 
-  postPatch = ''
-    go mod init github.com/IzakMarais/reporter
-  '';
+  patches = [
+    (fetchpatch2 {
+      name = "use-go-mod-and-remove-vendor-dirs";
+      url = "https://github.com/IzakMarais/reporter/commit/e844b3f624e0da3a960f98cade427fe54f595504.patch";
+      hash = "sha256-CdI7/mkYG6t6H6ydGu7atwk18DpagdP7uzfrZVKKlhA=";
+    })
+  ];
 
   postInstall = ''
     wrapProgram $out/bin/grafana-reporter \
       --prefix PATH : ${lib.makeBinPath [ tetex ]}
   '';
 
-  # Testing library used had a breaking API change and upstream didn't adapt.
-  doCheck = false;
-
   meta = {
     description = "PDF report generator from a Grafana dashboard";
     mainProgram = "grafana-reporter";
