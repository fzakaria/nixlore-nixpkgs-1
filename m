From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: form `GOFLAGS` from `goFlags`
Date: Fri, 29 Nov 2024 22:01:00 +0000
Message-ID: <359744.rc1863957044@nixpkgs.nixlore.dev>
In-Reply-To: <359744.patch.8bd0d067dc6d@nixpkgs.nixlore.dev>
References: <359744@nixpkgs.nixlore.dev> <359744.patch.8bd0d067dc6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359744#discussion_r1863957044
X-GitHub-Login: TomaSajt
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

I'm not sure if we should do this from nix.

Can't we perhaps have `goFlags` be used as a bash array and set `GOFLAGS` later in bash?
