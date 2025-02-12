From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.sectxt: init at 0.9.6
Date: Wed, 12 Feb 2025 15:09:25 +0000
Message-ID: <378273.rc1952848138@nixpkgs.nixlore.dev>
In-Reply-To: <378273.patch.34e43a34d4e6@nixpkgs.nixlore.dev>
References: <378273@nixpkgs.nixlore.dev> <378273.patch.34e43a34d4e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378273#discussion_r1952848138
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sectxt/default.nix b/pkgs/development/python-modules/sectxt/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonRelaxDeps = [
> +    "requests"
> +    "langcodes"
> +    "pgpy-dtc"
> +    "validators"
> +  ];
> +
> +  doCheck = false;

The following diff unblocks `pytest` and also adds the `pythonImportCheck`.
Tested successfully on `x86-64-linux` and `aarch64-linux`.

```diff
diff --git a/pkgs/development/python-modules/sectxt/default.nix b/pkgs/development/python-modules/sectxt/default.nix
index 0dcda5d03dce..186ffe143690 100644
--- a/pkgs/development/python-modules/sectxt/default.nix
+++ b/pkgs/development/python-modules/sectxt/default.nix
@@ -9,6 +9,8 @@
   langcodes,
   pgpy-dtc,
   validators,
+  requests-mock,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -42,7 +44,12 @@ buildPythonPackage rec {
     "validators"
   ];
 
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  pythonImportsCheck = [ "sectxt" ];
 
   meta = {
     homepage = "https://github.com/DigitalTrustCenter/sectxt";
```
