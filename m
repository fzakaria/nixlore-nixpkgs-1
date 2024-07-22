From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimme-aws-creds: fix build override fido2 dependency
Date: Mon, 22 Jul 2024 20:19:41 +0000
Message-ID: <324373.rc1687096815@nixpkgs.nixlore.dev>
In-Reply-To: <324373.rc1687093174@nixpkgs.nixlore.dev>
References: <324373@nixpkgs.nixlore.dev> <324373.rc1687093174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324373#discussion_r1687096815
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gimme-aws-creds/default.nix b/pkgs/tools/admin/gimme-aws-creds/default.nix
> @@ -14,11 +14,22 @@ let
>        fido2 = super.fido2.overridePythonAttrs (oldAttrs: rec {
>          version = "0.9.3";
>          format = "setuptools";
> +        pyproject = null;

This returns the following error
```
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/dv1bg4hqjsf4mi21rncvmfhgbac5ckg1-source/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: assertion '((pyproject != null) -> (format == null))' failed
       at /nix/store/dv1bg4hqjsf4mi21rncvmfhgbac5ckg1-source/pkgs/development/interpreters/python/mk-python-derivation.nix:156:1:
          155|
          156| assert (pyproject != null) -> (format == null);
             | ^
          157|
```
