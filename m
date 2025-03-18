From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Tue, 18 Mar 2025 12:38:20 +0000
Message-ID: <383648.rc2000953663@nixpkgs.nixlore.dev>
In-Reply-To: <383648.rc1965532268@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev> <383648.rc1965532268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#discussion_r2000953663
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

I'm not convinced that making contributors add boilerplate is a good way forward here. If necessary, I'd much rather have something like [this comment](https://github.com/NixOS/nixpkgs/issues/175605#issuecomment-1381007025) from the (as yet unresolved) underlying issue suggests: Make `runHook` idempotent and always run hooks in the default builder.
