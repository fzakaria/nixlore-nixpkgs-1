From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Wed, 30 Jul 2025 21:51:22 +0000
Message-ID: <418255.rc2243929465@nixpkgs.nixlore.dev>
In-Reply-To: <418255.rc2236538455@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.rc2236538455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2243929465
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -255,6 +258,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      hash = "sha256-JBheazg1OFkx8vUl2l8+34BoEPVURBQJHxqntOBYB60=";
> +      includes = [ "src/nspawn/meson.build" ];
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/systemd/systemd/commit/d95818f5221d9b9b19648cffa0cb2407f023b27e.patch";
> +      hash = "sha256-FTpWGec5ivlkyEEDMCPaLE+BH91e7JI0kH8pS88bBDY=";
> +      excludes = [ "test/fuzz/meson.build" ];
> +    })

I'd say we could even get away with not enabling logind at all (for any hostPlatform) because we didn't enable it before and it wasn't even introduced in this release. It was in linux-pam for a while (at least since 1.5.3, see this [PR](https://github.com/linux-pam/linux-pam/pull/541)). In a way, you enabling logind here has nothing to do with upgrading the package.

I'm happy with waiting to enable logind support until the next systemd version. But we should get this package bumped asap. This would also allow us to avoid the dance with kbd and systemd entirely.
