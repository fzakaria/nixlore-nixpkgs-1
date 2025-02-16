From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo: init at 4.64
Date: Sun, 16 Feb 2025 03:38:16 +0000
Message-ID: <381582.rc1957233564@nixpkgs.nixlore.dev>
In-Reply-To: <381582.patch.0aedf7e299aa@nixpkgs.nixlore.dev>
References: <381582@nixpkgs.nixlore.dev> <381582.patch.0aedf7e299aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381582#discussion_r1957233564
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +          POSITIONAL_ARGS+=("$1")
> +          shift
> +          ;;
> +      esac
> +    done
> +
> +    if [[ -n $IDCARD ]]; then
> +      ${jre8}/bin/java -Dsun.security.smartcardio.library=${pcsclite.lib}/lib/libpcsclite.${ext} -jar ../lib/E-IMZO.jar

Maybe it'd be good to have an env var which handles the extra Java arguments instead of needing to do this odd if else.
