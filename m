From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horcrux: init at unstable-2023-09-19
Date: Wed, 01 May 2024 04:44:46 +0000
Message-ID: <307856.rc1585887553@nixpkgs.nixlore.dev>
In-Reply-To: <307856.rc1585860500@nixpkgs.nixlore.dev>
References: <307856@nixpkgs.nixlore.dev> <307856.rc1585860500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307856#discussion_r1585887553
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/horcrux/package.nix b/pkgs/by-name/ho/horcrux/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jesseduffield";
> +    repo = "horcrux";
> +    rev = "5e848abcca49a7ad359f5a24ef4ca7e0eda80889";
> +    hash = "sha256-YOu3qJadfyA6MKW8OFLr0pFjGMOgCGie2f8VbG79IY0=";
> +  };
> +
> +  vendorHash = null;

https://ryantm.github.io/nixpkgs/languages-frameworks/go/

> vendorHash: is the hash of the output of the intermediate fetcher derivation.
> vendorHash can also be set to null. In that case, rather than fetching the dependencies and vendoring them, the dependencies vendored in the source repo will be used.

It is also used in cases where the package is pure, not requiring extra dependencies.
