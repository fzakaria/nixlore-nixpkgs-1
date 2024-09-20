From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312.diagrams-as-code: fix build failure due to pyaml constraint
Date: Fri, 20 Sep 2024 17:14:20 +0000
Message-ID: <343308.patch.6de28904bbfa@nixpkgs.nixlore.dev>
In-Reply-To: <343308@nixpkgs.nixlore.dev>
References: <343308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343308/commits/6de28904bbfa4c7fe03435186cfd34515d41a3a2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diagrams-as-code/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/diagrams-as-code/package.nix b/pkgs/by-name/di/diagrams-as-code/package.nix
index cbce445d630a..fd748332c230 100644
--- a/pkgs/by-name/di/diagrams-as-code/package.nix
+++ b/pkgs/by-name/di/diagrams-as-code/package.nix
@@ -29,6 +29,7 @@ python3Packages.buildPythonPackage rec {
   pythonRelaxDeps = [
     "diagrams"
     "pydantic"
+    "pyyaml"
   ];
 
   pythonImportsCheck = [ "diagrams_as_code" ];
