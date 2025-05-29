From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2hs: init at v4.1
Date: Thu, 29 May 2025 14:28:01 +0000
Message-ID: <412049.rc2114094192@nixpkgs.nixlore.dev>
In-Reply-To: <412049.patch.f7c64722e523@nixpkgs.nixlore.dev>
References: <412049@nixpkgs.nixlore.dev> <412049.patch.f7c64722e523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412049#discussion_r2114094192
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d2/d2hs/package.nix b/pkgs/by-name/d2/d2hs/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    curl
> +  ];
> +  enableParallelBuilding = true;
> +  passthru.updateScript = nix-update-script { };
> +  installPhase = ''
> +    install -Dm755 ./d2hs $out/bin/d2hs
> +  '';
> +  meta = with lib; {

remove with lib; as it increases eval times
