From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updog: modernize
Date: Fri, 30 May 2025 23:45:00 +0000
Message-ID: <412491.r2882887800@nixpkgs.nixlore.dev>
In-Reply-To: <412491@nixpkgs.nixlore.dev>
References: <412491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412491#pullrequestreview-2882887800
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/by-name/up/updog/package.nix b/pkgs/by-name/up/updog/package.nix
index f35ae1cb2279..8a3211f7d9d3 100644
--- a/pkgs/by-name/up/updog/package.nix
+++ b/pkgs/by-name/up/updog/package.nix
@@ -8,6 +8,7 @@
 python3Packages.buildPythonApplication rec {
   pname = "updog";
   version = "1.4";
+  pyproject = true;

   src = fetchFromGitHub {
     owner = "sc0tfree";
@@ -16,6 +17,10 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-e6J4Cbe9ZRb+nDMi6uxwP2ZggbNDyKysQC+IcKCDtIw=";
   };

+  build-system = with python3Packages; [
+    setuptools
+  ];
+
   dependencies = with python3Packages; [
     colorama
     flask
```

The default `format = "setuptools"` can be replaced with `format = "pyproject"` or `pyproject = true` to use the newer pypa setup hook.
