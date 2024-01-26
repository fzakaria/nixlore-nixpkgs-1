From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloudfox: add ldflags
Date: Fri, 26 Jan 2024 12:15:12 +0000
Message-ID: <283994.patch.2f330f48c652@nixpkgs.nixlore.dev>
In-Reply-To: <283994@nixpkgs.nixlore.dev>
References: <283994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283994/commits/2f330f48c6529cd273038b581421c9459a9c5d30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cloudfox/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/security/cloudfox/default.nix b/pkgs/tools/security/cloudfox/default.nix
index a12531036313..ab5f395f27c8 100644
--- a/pkgs/tools/security/cloudfox/default.nix
+++ b/pkgs/tools/security/cloudfox/default.nix
@@ -16,6 +16,11 @@ buildGoModule rec {
 
   vendorHash = "sha256-qPIMmyKTmZEmxlLLftRMnBXvo22WFROYlCAAsAb7jDg=";
 
+  ldflags = [
+    "-w"
+    "-s"
+  ];
+
   # Some tests are failing because of wrong filename/path
   doCheck = false;
 
