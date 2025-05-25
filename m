From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Sun, 25 May 2025 11:50:26 +0000
Message-ID: <401281.rc2106176650@nixpkgs.nixlore.dev>
In-Reply-To: <401281.patch.ecc86b38f6da@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev> <401281.patch.ecc86b38f6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2106176650
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -115,7 +115,7 @@
>              "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
>              "rustflags" = [ "-C", "target-feature=${
>                if pkgsTargetTarget.stdenv.targetPlatform.isStatic then "+" else "-"
> -            }crt-static" ]
> +            }crt-static", "--remap-path-prefix", "@BUILD_TOP@=/build" ]

I know I'm suggesting this late, but it wouldn't be possible to just make this relative, would it? Might make using gdb easier.
