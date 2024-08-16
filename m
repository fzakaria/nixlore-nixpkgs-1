From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Fri, 16 Aug 2024 21:49:05 +0000
Message-ID: <295107.rc1720385236@nixpkgs.nixlore.dev>
In-Reply-To: <295107.rc1676834746@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.rc1676834746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1720385236
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  pkg-config,
> +  sophus,
> +  tbb,
> +  nix-update-script
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "basalt-monado";
> +  version = "release-673cc5c6";

> Which this clearly violates.

Oh, I thought they'd applied my patch. Yea, that needs fixing.

> And again, this is not meaningful, it's just some rando git commit, that's not a numerical version.

There are no numerical versions to basalt-monado. According to the applicable [naming guidelines](https://github.com/NixOS/nixpkgs/blob/ff93fa8385374ab39eafc2dc882f699bc010f49a/pkgs/README.md?plain=1#L344-L362)

- The `pname` and the `version` attribute _must not_ contain uppercase letters — e.g., `"mplayer"` instead of `"MPlayer"`.

Satisfied.

- The `version` attribute _must_ start with a digit e.g., `"0.3.1rc2"` or `"0-unstable-1970-01-01"`.

Not satisfied, ergo my patch.

 - If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit. The date _must_ be in `"YYYY-MM-DD"` format.

Not applicable, as there is an assigned version.

- If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning / tagging schema - then the latest upstream version in the above schema should be `0`.

Not applicable, as there are releases.

So, in summary: the only blocking change is to prefix the release with a digit.
