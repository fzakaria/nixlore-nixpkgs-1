From: "mrubli" <mrubli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: fix broken package updates
Date: Tue, 22 Apr 2025 07:41:45 +0000
Message-ID: <394337.rc2053527192@nixpkgs.nixlore.dev>
In-Reply-To: <394337.rc2051494051@nixpkgs.nixlore.dev>
References: <394337@nixpkgs.nixlore.dev> <394337.rc2051494051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394337#discussion_r2053527192
X-GitHub-Login: mrubli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
> @@ -52,6 +52,11 @@ let
> 
>        cat << EOF > $out/bin/${pname}
>        #!${stdenvNoCC.shell}
> +      updater_xml="\$HOME/.stm32cubemx/thirdparties/db/updaterThirdParties.xml"
> +      if [ -e "\$updater_xml" ] && [ ! -w "\$updater_xml" ]; then
> +        echo "Warning: Unwritable \$updater_xml prevents CubeMX software packages from working correctly. Fixing that."
> +        chmod u+w "\$updater_xml"

I've applied your suggestion and rebased the branch on top of `master` again.
