From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: fix pyopenssl issue
Date: Thu, 29 May 2025 16:59:05 +0000
Message-ID: <412116.rc2114375005@nixpkgs.nixlore.dev>
In-Reply-To: <412116.patch.84eb65587a82@nixpkgs.nixlore.dev>
References: <412116@nixpkgs.nixlore.dev> <412116.patch.84eb65587a82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412116#discussion_r2114375005
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -21,7 +21,20 @@
> [...]
> -  pythonEnv = python3.withPackages (
> +  pythonCustom = python3.override {
> +    self = pythonCustom;
> +    packageOverrides = _: super: {
> +      pyopenssl = super.pyopenssl.overridePythonAttrs (old: rec {
> +        version = "24.2.1";
> +        src = old.src.override {
> +          rev = "refs/tags/${version}";

```suggestion
          tag = version;
```
