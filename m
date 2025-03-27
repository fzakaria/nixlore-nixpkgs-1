From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak-magic-link: init at 0.38
Date: Thu, 27 Mar 2025 17:03:30 +0000
Message-ID: <393269.rc2017171285@nixpkgs.nixlore.dev>
In-Reply-To: <393269.patch.85d5d8c63722@nixpkgs.nixlore.dev>
References: <393269@nixpkgs.nixlore.dev> <393269.patch.85d5d8c63722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393269#discussion_r2017171285
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix b/pkgs/by-name/ke/keycloak/keycloak-magic-link/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-+fhWxAUlt9UVM81Ua2Mwek3D5Kzzk/Tsugbo0fLyxiA=";
> +  };
> +
> +  mvnHash = "sha256-edBdooR+KqY0JKwxdwTd5AxJ0qn3MV9xLrqYukIq2oY=";
> +
> +  installPhase = ''
> +    install -Dm644 target/keycloak-magic-link-${version}.jar $out/keycloak-magic-link-${version}.jar

add runHook {pre,post}Install
