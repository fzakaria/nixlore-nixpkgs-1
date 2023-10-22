From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `qemu-utils`: reduce build closure size
Date: Sun, 22 Oct 2023 08:15:28 +0000
Message-ID: <262579.rc1367859940@nixpkgs.nixlore.dev>
In-Reply-To: <262579.patch.310e449b0420@nixpkgs.nixlore.dev>
References: <262579@nixpkgs.nixlore.dev> <262579.patch.310e449b0420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262579#discussion_r1367859940
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -243,10 +248,62 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +                echo "make sure the build only produced the tools and nothing else"
> +              fi
> +              ;;
> +            qemu-system-*) # custom message, but just a special case of *)
> +              echo "unexpected binary in qemu-utils package: $bin"
> +              echo "qemu-utils is not supposed to contain the emulator"
> +              exit 1
> +              ;;

This seems overly defensive to me.  We're explicitly telling it not to build any system emulators.  I don't think we need to second guess the build system.
