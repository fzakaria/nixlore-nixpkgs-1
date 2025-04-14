From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keepassxc: move to by-name, modernize, fix build on darwin
Date: Mon, 14 Apr 2025 20:55:08 +0000
Message-ID: <398600.rc2042913646@nixpkgs.nixlore.dev>
In-Reply-To: <398600.rc2042870428@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev> <398600.rc2042870428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600#discussion_r2042913646
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -77,18 +77,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        );
> +      in
> +      ''
> +        make test ARGS+="-E '${disabledTests}' --output-on-failure"
> +
> +        runHook postCheck
> +      ''
> +    );

Definitely. Done!
