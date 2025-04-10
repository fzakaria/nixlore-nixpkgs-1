From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-prole: add shell completions
Date: Thu, 10 Apr 2025 00:22:02 +0000
Message-ID: <397508.rc2036314100@nixpkgs.nixlore.dev>
In-Reply-To: <397508.patch.298aa40f23f2@nixpkgs.nixlore.dev>
References: <397508@nixpkgs.nixlore.dev> <397508.patch.298aa40f23f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397508#discussion_r2036314100
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-prole/package.nix b/pkgs/by-name/gi/git-prole/package.nix
> @@ -25,9 +25,19 @@ rustPlatform.buildRustPackage {
> [...]
> -    bash
>    ];
>  
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''

I think this breaks on cross-compilation, can you add a conditional? See an example here:

https://github.com/NixOS/nixpkgs/blob/da88ca0530b70c3e72e814726c4c740d5c3dbef0/pkgs/by-name/gi/git-gr/package.nix#L15-L16
