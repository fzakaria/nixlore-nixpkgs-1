From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Wed, 08 Oct 2025 12:16:32 +0000
Message-ID: <416436.rc2413663181@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2408291301@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2408291301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2413663181
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix b/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    dpkg-deb -x $src .
> +
> +    runHook postUnpack
> +  '';

`dpkg` has a setup hook, because it's used frequently through nixpkgs to extract `.deb` files. So it's enough to add `dpkg` to `nativeBuildInputs` if you want to extract `$src` with it. https://github.com/nixos/nixpkgs/tree/master/pkgs/by-name/dp/dpkg/setup-hook.sh
