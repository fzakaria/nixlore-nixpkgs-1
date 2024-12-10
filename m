From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange: add missing script dependencies
Date: Tue, 10 Dec 2024 15:40:40 +0000
Message-ID: <359602.rc1878337337@nixpkgs.nixlore.dev>
In-Reply-To: <359602.rc1875762662@nixpkgs.nixlore.dev>
References: <359602@nixpkgs.nixlore.dev> <359602.rc1875762662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359602#discussion_r1878337337
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
> @@ -90,6 +104,52 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    wrapProgram $terms/bin/taler-terms-generator \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          ghostscript_headless
> +          gnumake
> +          groff
> +          pandoc
> +          sphinx

Thanks, I was testing this in a non-pure environment so I didn't notice. Adding the `taler-exchange` derivation output to the `PATH` makes `taler-config` available to the command, which I think is no different from adding `taler-exchange` to the `buildInputs` if we were to move `taler-terms-generator` into a separate derivation.
