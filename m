From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.4.6 -> 5.0.9
Date: Tue, 23 Jul 2024 22:15:01 +0000
Message-ID: <303930.rc1688783862@nixpkgs.nixlore.dev>
In-Reply-To: <303930.patch.dfc6da9fee33@nixpkgs.nixlore.dev>
References: <303930@nixpkgs.nixlore.dev> <303930.patch.dfc6da9fee33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303930#discussion_r1688783862
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -70,11 +70,13 @@ let
> [...]
> +  version = "5.0.9";
>  
> -  src = fetchurl {
> -    url = "https://xpra.org/src/${pname}-${version}.tar.xz";
> -    hash = "sha256-BWf3nypfSrYCzpJ0OfBkecoHGbG1lEgu5jLZhfkIejQ=";
> +  src = fetchFromGitHub {
> +    owner = "Xpra-org";
> +    repo = pname;

We’re generally moving away from doing this with the `finalAttrs` migration. Could you set this to `"xpra"` specifically instead?
