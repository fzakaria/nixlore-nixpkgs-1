From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Sun, 29 Jun 2025 18:35:19 +0000
Message-ID: <420797.rc2173854978@nixpkgs.nixlore.dev>
In-Reply-To: <420797.rc2173851204@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev> <420797.rc2173851204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#discussion_r2173854978
X-GitHub-Login: dramforever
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

Firstly, I just did it for consistency. Secondly, we do need to set this for non-cross, but the part above for target is only included for cross, so I thought it ends up clearer this way.

If you specifically think we should *avoid* setting it for host on cross then I can change it.
