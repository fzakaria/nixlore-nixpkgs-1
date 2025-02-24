From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tectonic, tectonic-unwrapped, texpresso: fix build & clean up
Date: Mon, 24 Feb 2025 11:07:06 +0000
Message-ID: <384706.rc1967425733@nixpkgs.nixlore.dev>
In-Reply-To: <384706.patch.4a3755155c5d@nixpkgs.nixlore.dev>
References: <384706@nixpkgs.nixlore.dev> <384706.patch.4a3755155c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384706#discussion_r1967425733
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texpresso/tectonic.nix b/pkgs/tools/typesetting/tex/texpresso/tectonic.nix
> @@ -16,18 +10,23 @@ tectonic-unwrapped.override (old: {
> [...]
> +          # rebuild cargoDeps by hand because `.overrideAttrs cargoHash`
> +          # does not reconstruct cargoDeps (a known limitation):
> +          cargoDeps = rustPlatform.fetchCargoVendor {
> +            inherit (finalAttrs) src;
> +            name = "${finalAttrs.pname}-${finalAttrs.version}";
> +            hash = finalAttrs.cargoHash;
> +            patches = finalAttrs.cargoPatches;
> +          };

Well done! I was very close but my internet connection was too slow to try out things in a reasonable manner :).
