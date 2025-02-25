From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvisual: remove SDL dependency and refactor
Date: Tue, 25 Feb 2025 17:24:07 +0000
Message-ID: <384912.rc1970231736@nixpkgs.nixlore.dev>
In-Reply-To: <384912.rc1969175973@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev> <384912.rc1969175973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912#discussion_r1970231736
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
> @@ -32,27 +35,26 @@ stdenv.mkDerivation rec {
> [...]
>  
>    configureFlags =
> -    lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> -      # Remove when 0.5.x is published.
> -      "--disable-lv-tool"
> -    ]
> +    lib.optional (!withLvTool) "--disable-lv-tool"
> +    ++ lib.optional (!withExamples) "--disable-examples"

Done
