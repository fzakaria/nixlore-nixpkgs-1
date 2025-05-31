From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpa2-leaf: init at 0.2
Date: Sat, 31 May 2025 01:28:23 +0000
Message-ID: <412538.rc2116976942@nixpkgs.nixlore.dev>
In-Reply-To: <412538.rc2116965398@nixpkgs.nixlore.dev>
References: <412538@nixpkgs.nixlore.dev> <412538.rc2116965398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412538#discussion_r2116976942
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leaf-arpa2/package.nix b/pkgs/by-name/le/leaf-arpa2/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  quick-sasl,
> +  lillydap,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  # leaf is already used
> +  pname = "leaf-arpa2";

IMO, there is a limited number of derivations named `leaf` something, so this would show up in either case, but looking at this from another angle, if we adopt the namespace then searching for `arpa2` will give you all derivations related to this project.

Furthermore, this could also allow us to filter for related derivations more easily by just checking if their `pname` prefix matches the `arpa2` namespace.
