From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Tue, 08 Jul 2025 12:26:45 +0000
Message-ID: <421313.rc2192378207@nixpkgs.nixlore.dev>
In-Reply-To: <421313.rc2192286149@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev> <421313.rc2192286149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#discussion_r2192378207
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
> @@ -3,39 +3,71 @@
> [...]
> +      url,
> +      name ? null,
> +      hash ? "",
> +      outputHash ? "",
> +      outputHashAlgo ? "",
> +      sha256 ? "",
> +      fetchSubrepos ? false,
> +      ...

So that users can pass any argument to `stdenv.mkDerivation`. For example, it might make sense for them to override `unpackPhase` or something. Regardless, I think this is a good thing to keep.
