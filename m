From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: allow octothorpe characters in SAE password
Date: Fri, 15 Nov 2024 10:28:57 +0000
Message-ID: <356079.rc1843557456@nixpkgs.nixlore.dev>
In-Reply-To: <356079.patch.027e77778c87@nixpkgs.nixlore.dev>
References: <356079@nixpkgs.nixlore.dev> <356079.patch.027e77778c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356079#discussion_r1843557456
X-GitHub-Login: oddlama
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

Using `sae_password_file` will break existing setups that use comments in their password file. The logic was added to explicitly allow comments, but you are of course right in that the regex is currently wrong.

A better solution IMO would be to just use the correct regex `^\s*#`.
