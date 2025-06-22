From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcsh: 2.0.8 -> 2.0.10
Date: Sun, 22 Jun 2025 17:53:04 +0000
Message-ID: <417075.rc2160417260@nixpkgs.nixlore.dev>
In-Reply-To: <417075.patch.c249aba29ec8@nixpkgs.nixlore.dev>
References: <417075@nixpkgs.nixlore.dev> <417075.patch.c249aba29ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417075#discussion_r2160417260
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcsh/package.nix b/pkgs/by-name/vc/vcsh/package.nix
> @@ -2,24 +2,30 @@
> [...]
>    pname = "vcsh";
> -  version = "2.0.8";
> +  version = "2.0.10";
>  
>    src = fetchurl {
> -    url = "https://github.com/RichiH/vcsh/releases/download/v${version}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-VgRA3v5PIKwizmXoc8f/YMoMCDGFJK/m2uhq3EsT1xQ=";
> +    url = "https://github.com/RichiH/vcsh/releases/download/v${finalAttrs.version}/vcsh-${finalAttrs.version}.zip";

If we're already pulling in autotools now, we should switch to `fetchFromGitHub`. This would only need `ronn` as build time dependency in addition, which we already have in nixpkgs.

https://github.com/RichiH/vcsh/blob/main/doc/INSTALL.md#installing-from-source
