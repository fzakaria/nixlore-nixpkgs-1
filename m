From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.niquests: init at 3.14.1
Date: Wed, 25 Jun 2025 14:08:57 +0000
Message-ID: <419602.rc2166818097@nixpkgs.nixlore.dev>
In-Reply-To: <419602.patch.10534f21bba7@nixpkgs.nixlore.dev>
References: <419602@nixpkgs.nixlore.dev> <419602.patch.10534f21bba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419602#discussion_r2166818097
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qh3/default.nix b/pkgs/development/python-modules/qh3/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit pname version src;
> +    hash = "sha256-60CNjI3d0pCk6L0nzM+Dbtg8CTppudZPudvY0MFFHvI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    rustfmt

Out of interest, why did you include Rustfmt? The only place in the code it's mentioned in is the Pre-commit manifest, which is not present here and thus (presumably) there's nothing to launch Rustfmt with
