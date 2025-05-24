From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Sat, 24 May 2025 05:55:03 +0000
Message-ID: <383648.rc2105717977@nixpkgs.nixlore.dev>
In-Reply-To: <383648.rc1965532268@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.rc1965532268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r2105717977
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -133,113 +123,86 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> 
> +  installPhase = ''
>      mkdir -p $out
>      cp -R -T ../vscode-reh-web-${vsBuildTarget} $out
> -    ln -s ${nodejs}/bin/node $out
> -
> -    runHook postInstall
> +    ln -sf ${nodejs}/bin/node $out

@bendlas good point. but for now, I hope you can add them so we can maybe get this backported to 25.05?
