From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Thu, 22 May 2025 14:19:14 +0000
Message-ID: <383648.rc2102690649@nixpkgs.nixlore.dev>
In-Reply-To: <383648.rc1965532595@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.rc1965532595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r2102690649
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -133,113 +123,86 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ' \;
>      '';
> 
> -  installPhase = ''
> -    runHook preInstall
> +  buildPhase = ''
> +    npm run gulp vscode-reh-web-${vsBuildTarget}-min
> +  '';

@bendlas the `pre`/`post` hooks are still missing.
