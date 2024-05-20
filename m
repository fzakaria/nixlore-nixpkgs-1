From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 15:42:17 +0000
Message-ID: <294504.rc1606944976@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1605800850@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1605800850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1606944976
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -54,10 +61,29 @@ let
> [...]
> +      disallowedRequisites = [
> +        stdenv'.cc
> +      ] ++ lib.optionals jitSupport [
> +        llvmPackages.llvm.out
> +        llvmPackages.llvm.dev
> +      ];
> +    };
> +    outputChecks.lib = {

> Once structuredAttrs are used, the top-level disallowedRequisites is not doing anything

If it fails silently, it's worth a bugreport fwiw.

> I'm not 100% sure whether that's actually fine, though. Whenever you need the -dev output, you'll be building something and not just running. So it seems fine to depend on the build environment in that case?

Have you checked with `nix why-depends` what exactly is introducing these references?
But yeah, given that the dev output is for building more stuff, I think we're fine here.
