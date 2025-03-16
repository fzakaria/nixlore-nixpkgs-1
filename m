From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk-cli: init at 1.22.15
Date: Sun, 16 Mar 2025 01:39:15 +0000
Message-ID: <390265.rc1997456924@nixpkgs.nixlore.dev>
In-Reply-To: <390265.patch.21e0faeb03ad@nixpkgs.nixlore.dev>
References: <390265@nixpkgs.nixlore.dev> <390265.patch.21e0faeb03ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390265#discussion_r1997456924
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trunk-cli/package.nix b/pkgs/by-name/tr/trunk-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    fetchurl (manifest.assets.${system} or (throw "Unsupported system: ${system}"));
> +
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -D $src $out/bin/trunk

runHook {pre,post}Install
