From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flet: fix out of the box experience
Date: Sun, 21 Jan 2024 05:33:44 +0000
Message-ID: <279936.rc1460721577@nixpkgs.nixlore.dev>
In-Reply-To: <279936.patch.777edcba88b9@nixpkgs.nixlore.dev>
References: <279936@nixpkgs.nixlore.dev> <279936.patch.777edcba88b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279936#discussion_r1460721577
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
> @@ -19,7 +19,8 @@ flutter.buildFlutterApplication rec {
>      rev = "v${version}";
>      hash = "sha256-58SMashinWhWZQuo8LTh83eS6ES70jomlGmZtAP9fz4=";
>    };
> -  sourceRoot = "source/client";
> +
> +  sourceRoot = "${src.name}/client";

This change shouldn't be part of the commit `python311Packages.flet: use shared src from flet-client-flutter as it's a monorepo`.
