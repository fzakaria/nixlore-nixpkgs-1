From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: allow octothorpe characters in SAE password
Date: Sun, 17 Nov 2024 19:31:40 +0000
Message-ID: <356079.rc1845585326@nixpkgs.nixlore.dev>
In-Reply-To: <356079.rc1843557456@nixpkgs.nixlore.dev>
References: <356079@nixpkgs.nixlore.dev> <356079.rc1843557456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356079#discussion_r1845585326
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -1025,8 +1025,7 @@ in {
>                      # Add sae passwords from file
>                      "20-saePasswordsFile" = mkIf (bssCfg.authentication.saePasswordsFile != null) (pkgs.writeShellScript "sae-passwords-file" ''
>                        HOSTAPD_CONFIG_FILE=$1
> -                      grep -v '\s*#' ${escapeShellArg bssCfg.authentication.saePasswordsFile} \
> -                        | sed 's/^/sae_password=/' >> "$HOSTAPD_CONFIG_FILE"
> +                      echo sae_password_file=${escapeShellArg bssCfg.authentication.saePasswordsFile} >> "$HOSTAPD_CONFIG_FILE"

> what type of multi-line value are you referring to?

The link to hostapd documentation I posted (which very well may be incorrect) mentioned the possibility of multi-line values by using a backslash at the end of a line.

Thanks for tracking down the parser for that particular `sae_password_file` config, quite unfortunate that they have a special parser just for that file and it doesn't seem to share the same syntax as the rest of their config. I definitely trust your judgement on this, you definitely have lots of familiarity with the ways of hostapd. I think my main confusion in this was that the nixos option `saePasswordsFile` had a similar name to the `sae_password_file` config supported directly by hostapd, yet different syntax. So as long as the intent is that the syntax is not meant to be the same, then not supporting passwords with `#` characters is probably fine.
