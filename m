From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Fri, 12 Jul 2024 11:11:44 +0000
Message-ID: <323866.rc1675697642@nixpkgs.nixlore.dev>
In-Reply-To: <323866.rc1675651369@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev> <323866.rc1675651369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#discussion_r1675697642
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

I think it would be nice both for testing and for debugging to provide an environment variable that will debug print the final cli flags in the wrapper before calling `vcpkg`. We could create a test where we set this envvar, and run the tool with a command such as `contact` or `--version`, and then verify that the resulting flags from the debug output looks sane.

What do you think?
