From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: form `GOFLAGS` from `goFlags`
Date: Sun, 01 Dec 2024 07:52:15 +0000
Message-ID: <359744.rc1864772015@nixpkgs.nixlore.dev>
In-Reply-To: <359744.rc1863957044@nixpkgs.nixlore.dev>
References: <359744@nixpkgs.nixlore.dev> <359744.rc1863957044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359744#discussion_r1864772015
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -171,16 +171,32 @@ in
> [...]
> -    GOFLAGS = GOFLAGS
> -      ++ lib.warnIf (lib.any (lib.hasPrefix "-mod=") GOFLAGS) "use `proxyVendor` to control Go module/vendor behavior instead of setting `-mod=` in GOFLAGS"
> -        (lib.optional (!finalAttrs.proxyVendor) "-mod=vendor")
> -      ++ lib.warnIf (builtins.elem "-trimpath" GOFLAGS) "`-trimpath` is added by default to GOFLAGS by buildGoModule when allowGoReference isn't set to true"
> -        (lib.optional (!allowGoReference) "-trimpath");
> +  env = args.env or { } // {
> +
> +    GOFLAGS = lib.concatStringsSep " " finalAttrs.goFlags;

After examining the implementation again, it turns out the `GOFLAGS` is only used during the `buildPhase` and `checkPhase` provided by `buildGoModule`, and the `configurePhase` is still adjusting the flags.

Let's form the GOFLAGS at the beginning of the `buildPhase` then.
