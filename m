From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/73] python3Packages.requests-futures: fix darwin sandbox build
Date: Fri, 25 Apr 2025 18:56:12 +0000
Message-ID: <401842.patch.193a4e87c229@nixpkgs.nixlore.dev>
In-Reply-To: <401842@nixpkgs.nixlore.dev>
References: <401842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401842/commits/193a4e87c229d87d5d00dbf6dd947a63a3c80574
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests-futures/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
index 6e146fe753b9..0e5c135282b6 100644
--- a/pkgs/development/python-modules/requests-futures/default.nix
+++ b/pkgs/development/python-modules/requests-futures/default.nix
@@ -40,6 +40,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "requests_futures" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Asynchronous Python HTTP Requests for Humans using Futures";
     homepage = "https://github.com/ross/requests-futures";
