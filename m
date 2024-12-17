From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.dask: 2024.11.2 -> 2024.12.0
Date: Tue, 17 Dec 2024 19:00:13 +0000
Message-ID: <361602.c2549363589@nixpkgs.nixlore.dev>
In-Reply-To: <361602@nixpkgs.nixlore.dev>
References: <361602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361602#issuecomment-2549363589
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind bumping dask-histogram:
```diff
diff --git a/pkgs/development/python-modules/dask-histogram/default.nix b/pkgs/development/python-modules/dask-histogram/default.nix
index 032f978cdef9..cb9b317e8cce 100644
--- a/pkgs/development/python-modules/dask-histogram/default.nix
+++ b/pkgs/development/python-modules/dask-histogram/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "dask-histogram";
-  version = "2024.9.1";
+  version = "2024.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask-contrib";
     repo = "dask-histogram";
     rev = "refs/tags/${version}";
-    hash = "sha256-k+hD5y9K6Jsm++H+IAWJ/Z3wlCN4fV8RIcyAnvOvem0=";
+    hash = "sha256-RLlHpz7gz/KaErxENPecqTiNaA0KCZu88OPIzAhsGJI=";
   };
 
   build-system = [
```
This is needed to fix a regression with the new versions.
