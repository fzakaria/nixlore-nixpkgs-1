From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf2: fix
Date: Sun, 26 May 2024 11:22:21 +0000
Message-ID: <314743.rc1615164134@nixpkgs.nixlore.dev>
In-Reply-To: <314743.rc1615155479@nixpkgs.nixlore.dev>
References: <314743@nixpkgs.nixlore.dev> <314743.rc1615155479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314743#discussion_r1615164134
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdf2/default.nix b/pkgs/development/python-modules/pypdf2/default.nix
> @@ -22,9 +21,10 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ flit-core ];
>  
> -  propagatedBuildInputs = lib.optionals (pythonOlder "3.10") [ typing-extensions ];
> +  dependencies = lib.optionals (pythonOlder "3.10") [ typing-extensions ];
>  
> -  nativeCheckInputs = [ unittestCheckHook ];
> +  # no test

`PyPDF2` back to  `PyPDF` after `v3.0.1`, but there’s no tag for that version in the `pypdf` repo.

I compared the source package downloaded from [PyPi](https://files.pythonhosted.org/packages/9f/bb/18dc3062d37db6c491392007dfd1a7f524bb95886eb956569ac38a23a784/PyPDF2-3.0.1.tar.gz) with the contents of pypdf [v3.0.0](https://github.com/py-pdf/pypdf/tree/3214dde1d2c0f7c9071ba4157d82cdb796dd73d4), and the only difference is that the source package from PyPi contains a warning about pypdf2 being deprecated. 

```
+warnings.warn(
+    message="PyPDF2 is deprecated. Please move to the pypdf library instead.",
+    category=DeprecationWarning,
+)
```

Should we downgrade it to version 3.0.0 and switch the source to GitHub?
