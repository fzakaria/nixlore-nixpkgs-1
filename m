From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sphinxcontrib-jquery: enable doCheck
Date: Sat, 30 Mar 2024 22:50:24 +0000
Message-ID: <300338.patch.72a6519af88a@nixpkgs.nixlore.dev>
In-Reply-To: <300338@nixpkgs.nixlore.dev>
References: <300338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300338/commits/72a6519af88a69e15400fe50e2965fe62c483410
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

runtime deps check fails otherwise.
---
 .../development/python-modules/sphinxcontrib-jquery/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sphinxcontrib-jquery/default.nix b/pkgs/development/python-modules/sphinxcontrib-jquery/default.nix
index fef662c85dae..74b0a8a24f5c 100644
--- a/pkgs/development/python-modules/sphinxcontrib-jquery/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-jquery/default.nix
@@ -33,6 +33,8 @@ buildPythonPackage rec {
     })
   ];
 
+  doCheck = true;
+
   nativeBuildInputs = [
     flit-core
   ];
