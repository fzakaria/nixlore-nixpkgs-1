From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uds: init at 0.27.6
Date: Fri, 06 Jun 2025 16:28:08 +0000
Message-ID: <414375.rc2132498942@nixpkgs.nixlore.dev>
In-Reply-To: <414375.rc2132423518@nixpkgs.nixlore.dev>
References: <414375@nixpkgs.nixlore.dev> <414375.rc2132423518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414375#discussion_r2132498942
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/uds/package.nix b/pkgs/by-name/ud/uds/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  env = {
> +    CGO_ENABLED = if stdenv.hostPlatform.isDarwin then "1" else "0";
> +  };
> +
> +  ldflags =
> +    let
> +      # Get versions from go.sum file

To elaborate this further - "import from derivation" (IFD) refers to using functions like `readFile` to produce a Nix expression depending on the contents of a derivation (in this case, `src`). This requires pausing evaluation, evaluating the `src` derivation, and then resuming evaluation, which makes Nix unable to compute the whole derivation in advance and therefore makes it very slow and forbidden in Nixpkgs.

This whole logic is *really* contrived. Are all of these parameters required? If so then it might be worthwhile to precompute these versions and store them in a locally-available file, which can be updated with an automatic update script.
