From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: allow octothorpe characters in SAE password
Date: Sat, 16 Nov 2024 19:06:01 +0000
Message-ID: <356079.rc1845202750@nixpkgs.nixlore.dev>
In-Reply-To: <356079.rc1843557456@nixpkgs.nixlore.dev>
References: <356079@nixpkgs.nixlore.dev> <356079.rc1843557456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356079#discussion_r1845202750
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

While that does fix the issue to allow passwords with the octothorpe character to not be ignored, my understanding is that comments can be included at the end of lines as well (basing this off of [this documentation](https://man.openbsd.org/hostapd.conf.5), LMK if there's somewhere better to look). In addition, I'm just not sure it feels so good to try re-implement the config parsing logic with regex, as there appears to be some more complex rules regarding multi-line values that wouldn't be handled by this regex. For the time being, I've changed my config to use `services.hostapd.radios.<name>.networks.<name>.settings.sae_password_file = /path/to/file`.
