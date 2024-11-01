From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.langgraph: relax `langgraph-sdk` dependency version
Date: Fri, 01 Nov 2024 12:13:56 +0000
Message-ID: <352850.patch.8a5df0055af1@nixpkgs.nixlore.dev>
In-Reply-To: <352850@nixpkgs.nixlore.dev>
References: <352850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352850/commits/8a5df0055af1513e5c7b3d46670ed0446e441ee8
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langgraph/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
index 6ddb731aab37..636da9ab1268 100644
--- a/pkgs/development/python-modules/langgraph/default.nix
+++ b/pkgs/development/python-modules/langgraph/default.nix
@@ -59,6 +59,7 @@ buildPythonPackage rec {
     langgraph-sdk
   ];
 
+  pythonRelaxDeps = [ "langgraph-sdk" ];
   pythonImportsCheck = [ "langgraph" ];
 
   # postgresql doesn't play nicely with the darwin sandbox:
