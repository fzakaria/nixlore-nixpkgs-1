From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.4.1 -> 1.5.0
Date: Thu, 18 Jul 2024 02:33:08 +0000
Message-ID: <326187.rc1682017329@nixpkgs.nixlore.dev>
In-Reply-To: <326187.rc1681559210@nixpkgs.nixlore.dev>
References: <326187@nixpkgs.nixlore.dev> <326187.rc1681559210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326187#discussion_r1682017329
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -21,13 +21,13 @@ let
> [...]
> -  version = "1.4.1";
> +  version = "1.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "mesonbuild";
>      repo = "meson";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-RBE4AUF5fymUA87JEDWtpUFXmVPFzdhZgDI7/kscTx4=";

I think this is already using SRI hash (`hash = "<algo>-<hash>";`), non-SRI hash looks like `sha{1,256,512} = "<hash>";`

Relavant:
- https://github.com/NixOS/nixpkgs/blob/521d48afa9ae596930a95325529df27fa7135ff5/pkgs/build-support/fetchurl/default.nix#L64-L65
- https://github.com/NixOS/nixpkgs/blob/521d48afa9ae596930a95325529df27fa7135ff5/pkgs/build-support/fetchurl/default.nix#L67-L72

EDIT: I'm wrong, apparently there's a new SRI hash format. Check below
