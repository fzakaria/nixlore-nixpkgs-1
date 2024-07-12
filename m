From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Fri, 12 Jul 2024 13:42:41 +0000
Message-ID: <323866.rc1675950196@nixpkgs.nixlore.dev>
In-Reply-To: <323866.rc1675651369@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev> <323866.rc1675651369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#discussion_r1675950196
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
> @@ -47,23 +49,100 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +              ;;
> +          '';
> +        in lib.concatMapStringsSep "\n" f argsWithDefault}
> +        *)
> +          FINAL_NONMODIFIED_ARGS+=(''${ARGS[i]})
> +          ;;
> +      esac
> +    done

I've added a basic test. It should be able to report any syntactic failures of the wrapper in case the script suddenly doesn't run at all, as well as basic functionality errors.
