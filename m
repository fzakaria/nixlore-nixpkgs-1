From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfaketime: ignore a failing test on aarch64-darwin for now
Date: Wed, 04 Jun 2025 14:15:48 +0000
Message-ID: <413916.rc2126719683@nixpkgs.nixlore.dev>
In-Reply-To: <413916.patch.1227d66e1959@nixpkgs.nixlore.dev>
References: <413916@nixpkgs.nixlore.dev> <413916.patch.1227d66e1959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413916#discussion_r2126719683
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
> @@ -18,9 +18,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ./nix-store-date.patch
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
> +      # fix build on aarch64-darwin.
> +      # ref. https://github.com/wolfcw/libfaketime/pull/497
> +      # this was merged upstream an can be removed on next release
> +      (fetchpatch {
> +        url = "https://github.com/wolfcw/libfaketime/pull/497.patch";

Isn't it better to fetch from the commit in the master branch? I think theoretically someone could re-open that PR and break the hash.
