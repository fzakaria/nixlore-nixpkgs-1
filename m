From: "drawnwren" <drawnwren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Account for uvicorn.optional-dependencies possibly missing
Date: Sat, 14 Dec 2024 00:48:40 +0000
Message-ID: <365075.patch.bebc7ed01284@nixpkgs.nixlore.dev>
In-Reply-To: <365075@nixpkgs.nixlore.dev>
References: <365075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365075/commits/bebc7ed01284a9da91bb520ff42f168bc8beacf9
X-GitHub-Login: drawnwren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastapi-cli/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-cli/default.nix b/pkgs/development/python-modules/fastapi-cli/default.nix
index 6b4598ad05a4..a1fcae96b6db 100644
--- a/pkgs/development/python-modules/fastapi-cli/default.nix
+++ b/pkgs/development/python-modules/fastapi-cli/default.nix
@@ -30,14 +30,11 @@ let
     dependencies = [
       typer
       uvicorn
-    ] ++ uvicorn.optional-dependencies.standard;
+    ] ++ ((uvicorn.optional-dependencies or { }).standard or []);
 
     optional-dependencies = {
-      standard = [
-        uvicorn
-      ] ++ uvicorn.optional-dependencies.standard;
+      standard = [ uvicorn ] ++ ((uvicorn.optional-dependencies or { }).standard or []);
     };
-
     doCheck = false;
 
     passthru.tests.pytest = self.overridePythonAttrs { doCheck = true; };
