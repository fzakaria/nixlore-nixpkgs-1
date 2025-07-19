From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crates-lsp: init at version 0.4.3
Date: Sat, 19 Jul 2025 14:35:47 +0000
Message-ID: <380675.rc2217334900@nixpkgs.nixlore.dev>
In-Reply-To: <380675.rc2217316401@nixpkgs.nixlore.dev>
References: <380675@nixpkgs.nixlore.dev> <380675.rc2217316401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380675#discussion_r2217334900
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crates-lsp/package.nix b/pkgs/by-name/cr/crates-lsp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "crates-lsp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-9+0qgdUn5l9oQQavbnR6rHe5zp5WHhGuRyOXt2Dv8Tw=";
> +  };
> +
> +  cargoHash = "sha256-oS6xi8BH5vCVOimYWsDoW0Na7eUXzeHKKSOwpK9wbu8=";
> +
> +  checkFlags = [

> If one were to build the package on `aarch64-darwin` for `x86_64-darwin`, for example through `pkgsCross.x86_64-darwin.crates-lsp`, I’d expect `buildPlatform` to be `aarch64-darwin` and `hostPlatform` `x86_64-darwin`. Is that assumption correct?

Yes.

> Assuming that the tests can be run by (user space) emulation, I’d expect them to succeed in that case.

I see what you mean now... because the "permission denied" we're getting in this case is probably a problem of the build environment. OK!
