From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagspaces: init at 5.9.2
Date: Mon, 28 Oct 2024 22:10:46 +0000
Message-ID: <336094.rc1819837013@nixpkgs.nixlore.dev>
In-Reply-To: <336094.patch.80fae1913e80@nixpkgs.nixlore.dev>
References: <336094@nixpkgs.nixlore.dev> <336094.patch.80fae1913e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336094#discussion_r1819837013
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tagspaces/package.nix b/pkgs/by-name/ta/tagspaces/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
> +      --set-default ELECTRON_IS_DEV 0 \
> +      --inherit-argv0
> +
> +    runHook postInstall
> +  '';
> +
> +  fixupPhase = lib.optionalString stdenv.isLinux ''

On Mac, this will produce an empty fixupPhase. It should include the hooks. Besides that you should use `hostPlatform.isLinux`
