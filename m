From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Wed, 17 Sep 2025 01:39:56 +0000
Message-ID: <401281.rc2354004636@nixpkgs.nixlore.dev>
In-Reply-To: <401281.rc2106176650@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev> <401281.rc2106176650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2354004636
X-GitHub-Login: winterqt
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

I unfortunately have no idea what you mean by this, can you elaborate? Do you mean that it should be remapped to a relative path? If so, what should that path be?
