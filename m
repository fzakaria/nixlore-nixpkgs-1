From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-plugin-docs: rename from tfplugindocs
Date: Wed, 01 Nov 2023 08:18:06 +0000
Message-ID: <264756.rc1378508056@nixpkgs.nixlore.dev>
In-Reply-To: <264756.rc1378489595@nixpkgs.nixlore.dev>
References: <264756@nixpkgs.nixlore.dev> <264756.rc1378489595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264756#discussion_r1378508056
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-plugin-docs/package.nix b/pkgs/by-name/te/terraform-plugin-docs/package.nix
> @@ -19,10 +21,14 @@ buildGoModule rec {
> [...]
>  
> +  nativeBuildInputs = [ makeWrapper ];
> +
>    subPackages = [
>      "cmd/tfplugindocs"
>    ];
>  
> +  allowGoReference = true;

Thanks for the review.

Yes we need to enable allowGoReference here, otherwise the build will fail with:

```console
error: output '/nix/store/pw904v0071lqxjkm1p7z0bmvvb161ap2-terraform-plugin-docs-0.16.0' is not allowed to refer to the following paths:
         /nix/store/dwmb0qcai52d0zkgpm6f5ifx2a8yvsdg-go-1.21.3
```

because the `buildGoModule` won't allow to reference the go compiler in the package.

And we need it to be in the PATH for the terraform-plugin-docs package.
