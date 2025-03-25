From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPgrxExtension: mark packages as broken on darwin
Date: Tue, 25 Mar 2025 13:44:12 +0000
Message-ID: <392868.rc2012141142@nixpkgs.nixlore.dev>
In-Reply-To: <392868.rc2011968429@nixpkgs.nixlore.dev>
References: <392868@nixpkgs.nixlore.dev> <392868.rc2011968429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392868#discussion_r2012141142
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
> @@ -178,6 +178,11 @@ let
>        (args.checkFeatures or [ ])
>        ++ (lib.optionals usePgTestCheckFeature [ "pg_test" ])
>        ++ [ "pg${pgrxPostgresMajor}" ];
> +
> +    meta = (args.meta or { }) // {
> +      # See comment in postgresql's generic.nix doInstallCheck section
> +      broken = stdenv.hostPlatform.isDarwin;

Eh, no, it would be the other way around. Nobody can opt-out - they would **all** be marked as broken on darwin. But if a package is broken in a different condition as well, that would be preserved.
