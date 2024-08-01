From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Thu, 01 Aug 2024 20:49:06 +0000
Message-ID: <331157.rc1700829022@nixpkgs.nixlore.dev>
In-Reply-To: <331157.rc1699284123@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev> <331157.rc1699284123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1700829022
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  dependencies = [
> +    cachecontrol
> +    lxml-html-clean
> +    requests
> +    six
> +  ];
> +

something like 
```
index 31aeedcd7807..e8d8cb61a334 100644
--- a/pkgs/development/python-modules/pywebcopy/default.nix
+++ b/pkgs/development/python-modules/pywebcopy/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pythonImportsCheck = [ "pywebcopy" ];
+
   build-system = [ setuptools ];
 
   dependencies = [

```
