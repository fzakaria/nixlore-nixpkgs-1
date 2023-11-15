From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-tool: init at unstable-2023-11-14
Date: Wed, 15 Nov 2023 03:21:52 +0000
Message-ID: <267578.rc1393589099@nixpkgs.nixlore.dev>
In-Reply-To: <267578.patch.d39efecc0d2a@nixpkgs.nixlore.dev>
References: <267578@nixpkgs.nixlore.dev> <267578.patch.d39efecc0d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267578#discussion_r1393589099
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-tool/package.nix b/pkgs/by-name/fr/framework-tool/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "FrameworkComputer";
> +    repo = "framework-system";
> +    rev = "491a587342a5d79366a25d803b7065169314279c";
> +    hash = "sha256-qDtW4DvY19enCfkOBRaako9ngAkmSreoNWlL4QE2FAk=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

This causes IFD (import from derivation), which is not allowed in nixpkgs, you may copy the lockfile instead.
