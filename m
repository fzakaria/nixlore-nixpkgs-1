From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Mon, 15 Sep 2025 22:59:33 +0000
Message-ID: <421125.rc2350288431@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.028af7c17dac@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.028af7c17dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2350288431
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -153,12 +175,15 @@ lib.makeOverridable (
>        // passthruAttrs
>        // {
>          inherit name;
> +      }
> +      # fetchurl / fetchzip is not a function, but fetchurlBoot is - ensure that the parameter is accepted and passed through
> +      // lib.optionalAttrs (!builtins.isFunction fetcher || (builtins.functionArgs fetcher) ? meta) {

@RossComputerGuy during the evening I noticed one corner case:

`legacyPackages.x86_64-linux.python312.pkgs.boto3.src.meta.identifiers.purl`

should resolve to an appropriate purl as well. This was not the case with your review'ed version. Do you have doubts about this compatibility interface or is this code too pessimistic and unnecessary? Reason for src.meta: otherwise each langauge needs to implement their own passthrough, which might be overkill for some cases - src might be sufficient
