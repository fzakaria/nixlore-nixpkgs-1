From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Insomnium: 0.2.3-a init.
Date: Fri, 26 Jan 2024 09:21:24 +0000
Message-ID: <283701.rc1467401875@nixpkgs.nixlore.dev>
In-Reply-To: <283701.rc1466130312@nixpkgs.nixlore.dev>
References: <283701@nixpkgs.nixlore.dev> <283701.rc1466130312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283701#discussion_r1467401875
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnium/default.nix b/pkgs/development/web/insomnium/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/{Applications/${appname}.app,bin}
> +      cp -R . $out/Applications/${appname}.app
> +      makeWrapper $out/Applications/${appname}.app/Contents/MacOS/${appname} $out/bin/${pname}
> +      runHook postInstall
> +    '';
> +  };

I'd expect a pedantic `cp -RP` so as not to break symlinks in macOS bundles, but `mv` just saves me a headache.

Also, `appname` doesn't provide much abstraction here, as it's used nowhere other than in `installPhase` and `sourceRoot`, and changing `appname` breaks them. Besides, `${appname}` is even longer than `Insomnium`.
