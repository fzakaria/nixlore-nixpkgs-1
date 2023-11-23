From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clj-kondo: Remove references to GraalVM derivation
Date: Thu, 23 Nov 2023 16:24:53 +0000
Message-ID: <269430.rc1403579948@nixpkgs.nixlore.dev>
In-Reply-To: <269430.rc1403305266@nixpkgs.nixlore.dev>
References: <269430@nixpkgs.nixlore.dev> <269430.rc1403305266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269430#discussion_r1403579948
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clj-kondo/default.nix b/pkgs/development/tools/clj-kondo/default.nix
> @@ -1,25 +1,32 @@
> [...]
> -  extraNativeImageBuildArgs = [
> -    "-H:+ReportExceptionStackTraces"
> -    "--no-fallback"
> -  ];
> +  graalvmDrv = graalvmCEPackages.graalvm-ce;
> +
> +  extraNativeImageBuildArgs =
> +    [ "-H:+ReportExceptionStackTraces" "--no-fallback" ];

I really don't like `nixfmt` formatting but I think the reasoning is fine here.
