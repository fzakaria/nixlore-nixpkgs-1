From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openinfraquote: init at 1.10.0
Date: Sat, 14 Jun 2025 00:46:12 +0000
Message-ID: <408563.rc2146321011@nixpkgs.nixlore.dev>
In-Reply-To: <408563.rc2145397759@nixpkgs.nixlore.dev>
References: <408563@nixpkgs.nixlore.dev> <408563.rc2145397759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408563#discussion_r2146321011
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openinfraquote-bin/package.nix b/pkgs/by-name/op/openinfraquote-bin/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      };
> +      sha256 = selectSystem {
> +        aarch64-linux = "sha256-u1SnjhyPP0Wj6P12Ns19K2yVIN+9Il5eYeXPOtXYHFc=";
> +        x86_64-darwin = "sha256-O8oZOWLj83WcjUAuNS8WoUgYEkOMdB7uocZD7vMVIhw=";
> +        x86_64-linux = "sha256-27Ceina/cB4+WMwQbawmSWq5i3CL267IpwQkN0onJw0";
> +      };
> +    in
> +    fetchurl {

1. They already have pre-build binaries, so it's easier to do it.
2. I plan to build this from source later, but right now that also requires packaging [hll](https://opam.ocaml.org/packages/hll/) and [pds](https://opam.ocaml.org/packages/pds/). I lack the time to package custom OCaml build systems. Might be easier than I think it is, but I'm not familiar with OCaml tooling on Nix.
