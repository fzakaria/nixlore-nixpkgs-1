From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.dbt-adapters: relax protobuf
Date: Wed, 16 Oct 2024 22:49:20 +0000
Message-ID: <349155.patch.9d0575a00263@nixpkgs.nixlore.dev>
In-Reply-To: <349155@nixpkgs.nixlore.dev>
References: <349155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349155/commits/9d0575a00263159b84e3cffae41ade98fcac7d70
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-adapters/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dbt-adapters/default.nix b/pkgs/development/python-modules/dbt-adapters/default.nix
index 50a775edfa4e..ce94c14f45ed 100644
--- a/pkgs/development/python-modules/dbt-adapters/default.nix
+++ b/pkgs/development/python-modules/dbt-adapters/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
+  pythonRelaxDeps = [ "protobuf" ];
+
   dependencies = [
     agate
     dbt-common
