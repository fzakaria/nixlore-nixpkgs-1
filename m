From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vigra: unstable-2022-01-11 -> 1.12.1
Date: Wed, 22 Jan 2025 12:42:27 +0000
Message-ID: <375773.rc1925257339@nixpkgs.nixlore.dev>
In-Reply-To: <375773.patch.29a144076ebf@nixpkgs.nixlore.dev>
References: <375773@nixpkgs.nixlore.dev> <375773.patch.29a144076ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375773#discussion_r1925257339
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
> @@ -20,28 +19,25 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "ukoethe";
>      repo = "vigra";
> -    rev = "093d57d15c8c237adf1704d96daa6393158ce299";
> -    sha256 = "sha256-pFANoT00Wkh1/Dyd2x75IVTfyaoVA7S86tafUSr29Og=";
> +    rev = "Version-${lib.replaceStrings [ "." ] [ "-" ] version}";
> +    sha256 = "sha256-ZmHj1BSyoMBCuxI5hrRiBEb5pDUsGzis+T5FSX27UN8=";

```suggestion
    tag = "Version-${lib.replaceStrings [ "." ] [ "-" ] version}";
    hash = "sha256-ZmHj1BSyoMBCuxI5hrRiBEb5pDUsGzis+T5FSX27UN8=";
```
