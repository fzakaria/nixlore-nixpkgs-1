From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add completions to spacectl
Date: Tue, 19 Nov 2024 15:29:42 +0000
Message-ID: <357298.rc1848579821@nixpkgs.nixlore.dev>
In-Reply-To: <357298.patch.7a1656b23006@nixpkgs.nixlore.dev>
References: <357298@nixpkgs.nixlore.dev> <357298.patch.7a1656b23006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357298#discussion_r1848579821
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacectl/package.nix b/pkgs/by-name/sp/spacectl/package.nix
> @@ -17,6 +17,13 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-SYfXG6YM0Q2rCnoTM2tYvE17uBCD8yQiW/5DTCxMPWo=";
>  
> +  postInstall = ''

We're running the built binary to generate these completions, so we need to make sure the system we're building on can execute code meant for the system it's building for (i.e., when cross compiling for aarch64-linux, can x86_64-linux run that code?)

We can do this with the following conditional
```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
