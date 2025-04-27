From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.requests-futures: fix darwin sandbox build
Date: Sun, 27 Apr 2025 09:48:34 +0000
Message-ID: <402244.patch.4e0ae1850562@nixpkgs.nixlore.dev>
In-Reply-To: <402244@nixpkgs.nixlore.dev>
References: <402244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402244/commits/4e0ae1850562a876784f600feb489a89af8bbea8
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests-futures/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
index 1760d1c0e7bd..ef75e1b2f429 100644
--- a/pkgs/development/python-modules/requests-futures/default.nix
+++ b/pkgs/development/python-modules/requests-futures/default.nix
@@ -37,6 +37,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "requests_futures" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Asynchronous Python HTTP Requests for Humans using Futures";
     homepage = "https://github.com/ross/requests-futures";
