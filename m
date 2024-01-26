From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Insomnium: 0.2.3-a init.
Date: Fri, 26 Jan 2024 03:41:22 +0000
Message-ID: <283701.rc1467195971@nixpkgs.nixlore.dev>
In-Reply-To: <283701.rc1466130312@nixpkgs.nixlore.dev>
References: <283701@nixpkgs.nixlore.dev> <283701.rc1466130312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283701#discussion_r1467195971
X-GitHub-Login: nephalemsec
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

Is there a particular reason why these changes are suggested? 

Both seem to build the exact same way on my end. Keen to learn.
