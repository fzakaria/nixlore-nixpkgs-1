From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.sectxt: init at 0.9.6
Date: Wed, 12 Feb 2025 15:12:19 +0000
Message-ID: <378273.rc1952853885@nixpkgs.nixlore.dev>
In-Reply-To: <378273.patch.6fa6f314bb65@nixpkgs.nixlore.dev>
References: <378273@nixpkgs.nixlore.dev> <378273.patch.6fa6f314bb65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378273#discussion_r1952853885
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy-dtc/default.nix b/pkgs/development/python-modules/pgpy-dtc/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    pyasn1
> +    cryptography
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];

Similarly, for `pgpy-dtc`:

```diff
diff --git a/pkgs/development/python-modules/pgpy-dtc/default.nix b/pkgs/development/python-modules/pgpy-dtc/default.nix
index 9558ec89cbdb..f59c3b01c949 100644
--- a/pkgs/development/python-modules/pgpy-dtc/default.nix
+++ b/pkgs/development/python-modules/pgpy-dtc/default.nix
@@ -32,6 +32,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pythonImportsCheck = [ "pgpy_dtc" ];
+
   meta = {
     homepage = "https://github.com/DigitalTrustCenter/PGPy_dtc";
     changelog = "https://github.com/DigitalTrustCenter/PGPy_dtc/releases/tag/${src.tag}";
```
