From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvisual: remove SDL dependency and refactor
Date: Sun, 09 Mar 2025 15:12:18 +0000
Message-ID: <384912.rc1986347004@nixpkgs.nixlore.dev>
In-Reply-To: <384912.rc1986343306@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev> <384912.rc1986343306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912#discussion_r1986347004
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
> @@ -33,26 +34,26 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ glib ] ++ lib.optional (withLvTool) SDL_compat;
>  
>    configureFlags =
> -    lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> -      # Remove when 0.5.x is published.
> -      "--disable-lv-tool"
> +    [
> +      (lib.enableFeature withLvTool "lv-tool")

> Honestly do we even need lvtool?

Probably not

> Or maybe even yeet this entire package?

I had a similar thought: #388447
