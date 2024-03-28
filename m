From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlang dstep: init at 1.0.4
Date: Thu, 28 Mar 2024 19:15:58 +0000
Message-ID: <299797.rc1543512234@nixpkgs.nixlore.dev>
In-Reply-To: <299797.patch.4f6dbf269650@nixpkgs.nixlore.dev>
References: <299797@nixpkgs.nixlore.dev> <299797.patch.4f6dbf269650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299797#discussion_r1543512234
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dstep/package.nix b/pkgs/by-name/ds/dstep/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "dstep";
> +  version = "1.0.0";
> +
> +  src = passthru.sources.${stdenv.hostPlatform.system} or (throw
> +    "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +  passthru = {

Why this strange use of `passthru`?

`passsthru` is employed when we do want to pass information to the outside world without triggering a rebuild.

Using it to pass the sources - that are expected as an input - goes completely out of its purposes.
