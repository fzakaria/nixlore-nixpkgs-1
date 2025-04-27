From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Sun, 27 Apr 2025 16:10:12 +0000
Message-ID: <402298.rc2062667965@nixpkgs.nixlore.dev>
In-Reply-To: <402298.patch.3930c9f69e78@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev> <402298.patch.3930c9f69e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#discussion_r2062667965
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/abs/default.nix b/pkgs/abs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    Besides many packages, notable attributes include:
> +
> +    - `_type`: A runtime type tag with value `"pkgs"`
> +    - `lib`: The standard library
> +    - `stdenv`: The standard build environment
> +    - `testers`: Functions that produce derivations that fail to build if something is wrong.
> +  */
> +  # TODO: review copied `crossOverlays` doc: isn't it supposed to be "host packages only"? We don't even have "target" in this context.

That's probably right, yes.

I think we should:
- Call them `hostOverlays`.
- Pass them to `overlays` if `isCross` is false.
- Pass them to `crossOverlays` if `isCross` is true.

That would match the new hostPlatform-centric interface, right?
