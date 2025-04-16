From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofumpt: use finalAttrs, versionCheckHook
Date: Wed, 16 Apr 2025 18:28:44 +0000
Message-ID: <397908.rc2047492108@nixpkgs.nixlore.dev>
In-Reply-To: <397908.patch.d8e9ce040227@nixpkgs.nixlore.dev>
References: <397908@nixpkgs.nixlore.dev> <397908.patch.d8e9ce040227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397908#discussion_r2047492108
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gofumpt/package.nix b/pkgs/by-name/go/gofumpt/package.nix
> @@ -24,31 +23,27 @@ buildGoModule rec {
>  
>    ldflags = [
>      "-s"
> -    "-X main.version=v${version}"
> +    "-X main.version=v${finalAttrs.version}"
>    ];
>  
> +  nativeCheckInputs = [ versionCheckHook ];

seems like version check should be in install check https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
```
