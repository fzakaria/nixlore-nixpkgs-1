From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Sun, 16 Jun 2024 21:48:24 +0000
Message-ID: <306216.rc1641988965@nixpkgs.nixlore.dev>
In-Reply-To: <306216.rc1641919700@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev> <306216.rc1641919700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#discussion_r1641988965
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcontrolcenter/package.nix b/pkgs/by-name/mc/mcontrolcenter/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    kmod
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 mcontrolcenter $out/bin/mcontrolcenter
> +    install -Dm755 helper/mcontrolcenter-helper $out/libexec/mcontrolcenter-helper
> +    install -Dm644 $src/resources/mcontrolcenter.svg $out/share/icons/hicolor/32x32/apps/mcontrolcenter.svg

I replaced `$src` with the relative path, also I replaced `32x32` with `scalable`
