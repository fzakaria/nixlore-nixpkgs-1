From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.oslo-log: fix build in darwin sandbox
Date: Thu, 05 Dec 2024 09:48:56 +0000
Message-ID: <362024.patch.a6346d9f5e0d@nixpkgs.nixlore.dev>
In-Reply-To: <362024@nixpkgs.nixlore.dev>
References: <362024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362024/commits/a6346d9f5e0d4ea63617c9af20138fe7431604de
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-log/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/oslo-log/default.nix b/pkgs/development/python-modules/oslo-log/default.nix
index 81a9bd5b8e4b..8e3c1514d733 100644
--- a/pkgs/development/python-modules/oslo-log/default.nix
+++ b/pkgs/development/python-modules/oslo-log/default.nix
@@ -56,6 +56,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "oslo_log" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "oslo.log library";
     mainProgram = "convert-json";
