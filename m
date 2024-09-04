From: "Kalle Fagerberg" <kalle.fagerberg@riskident.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubecolor: only include root package
Date: Wed, 04 Sep 2024 22:15:42 +0000
Message-ID: <339640.patch.aa675a6c32d4@nixpkgs.nixlore.dev>
In-Reply-To: <339640@nixpkgs.nixlore.dev>
References: <339640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339640/commits/aa675a6c32d494f163bf7f849626488eaf497fd8
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kubecolor repo defines multiple Go "main" packages:
kubecolor, configdoc, configschema, testcorpus, and imagegen

Only the first package, "kubecolor", should be included.
The other packages are only used during development of kubecolor itself.
---
 pkgs/applications/networking/cluster/kubecolor/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kubecolor/default.nix b/pkgs/applications/networking/cluster/kubecolor/default.nix
index b26453044327..458837486b74 100644
--- a/pkgs/applications/networking/cluster/kubecolor/default.nix
+++ b/pkgs/applications/networking/cluster/kubecolor/default.nix
@@ -15,6 +15,10 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" "-X main.Version=${version}" ];
 
+  subPackages = [
+    "."
+  ];
+
   meta = with lib; {
     description = "Colorizes kubectl output";
     mainProgram = "kubecolor";
