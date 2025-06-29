From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Sun, 29 Jun 2025 18:19:29 +0000
Message-ID: <420797.rc2173851204@nixpkgs.nixlore.dev>
In-Reply-To: <420797.patch.e7815aa83ccc@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev> <420797.patch.e7815aa83ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#discussion_r2173851204
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -91,13 +91,21 @@
> [...]
> +            )
> +          } ]
>          ''
>          + ''
>            [target."${stdenv.hostPlatform.rust.rustcTarget}"]
>            "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
> +          "rustflags" = [ ${
> +            lib.optionalString (!stdenv.hostPlatform.isx86_32) ''"-Cforce-frame-pointers=yes"''

Is there any point enabling them for the host platform? What would the use case be?
