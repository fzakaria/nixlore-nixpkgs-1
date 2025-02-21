From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Fri, 21 Feb 2025 15:24:35 +0000
Message-ID: <383648.rc1965677403@nixpkgs.nixlore.dev>
In-Reply-To: <383648.rc1965532268@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.rc1965532268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r1965677403
X-GitHub-Login: bendlas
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

same reason I deleted the esbuild patching: I don't think they are necessary. nothing sets a hook, the build seemed fine without them, so I applied occam's razor.

are you saying pre- and post-hooks should always be run, in custom phases?
