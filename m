From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libcdio: refactor
Date: Wed, 02 Apr 2025 07:59:48 +0000
Message-ID: <393134.rc2024285787@nixpkgs.nixlore.dev>
In-Reply-To: <393134.patch.afd32df18c02@nixpkgs.nixlore.dev>
References: <393134@nixpkgs.nixlore.dev> <393134.patch.afd32df18c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393134#discussion_r2024285787
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {

localize the `lib` buy putting it closer too its usage. There has been a longer-running trend to not use `with lib`.
