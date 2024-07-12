From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] miniupnpc: 2.2.7 -> 2.2.8, again
Date: Fri, 12 Jul 2024 06:04:58 +0000
Message-ID: <326402.rc1675361658@nixpkgs.nixlore.dev>
In-Reply-To: <326402.patch.497259f95bc1@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev> <326402.patch.497259f95bc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402#discussion_r1675361658
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
> @@ -35,6 +35,28 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://github.com/monero-project/monero/pull/9367
> +    (fetchpatch2 {
> +      url = "https://github.com/monero-project/monero/commit/d81da086ec5088a04b3f7b34831e72910300e2f7.patch?full_index=1";
> +      hash = "sha256-ZJGiDMk5DMmEXwzoUYPC+DIoebluFh54kMQtQU78ckI=";
> +      excludes = [ "external/miniupnp" ];
> +    })
> +
>      ./use-system-libraries.patch

A bit weird to me how these external patches don't allow us to not have also a local patch... However this shouldn't block this PR.
