From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] uhd: fix for boost187
Date: Wed, 08 Jan 2025 13:25:25 +0000
Message-ID: <372087.rc1907179380@nixpkgs.nixlore.dev>
In-Reply-To: <372087.patch.71733d190a88@nixpkgs.nixlore.dev>
References: <372087@nixpkgs.nixlore.dev> <372087.patch.71733d190a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372087#discussion_r1907179380
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
> @@ -179,6 +181,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (substitute {
> +      src = fetchpatch {
> +        name = "boost-187.patch";
> +        url = "https://github.com/EttusResearch/uhd/commit/adfe953d965e58b5931c1b1968899492c8087cf6.patch";
> +        hash = "sha256-qzxe6QhGoyBul7YjCiPJfeP+3dIoo1hh2sjgYmc9IiI=";
> +      };
> +      # The last two hunks in client.cc will fail without these substitutions
> +      substitutions = [

This shouldn't be a blocker, but next time I'd simply write my own backport patch.
