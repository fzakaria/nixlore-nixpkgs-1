From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: allow octothorpe characters in SAE password
Date: Sat, 16 Nov 2024 21:10:25 +0000
Message-ID: <356079.rc1845239831@nixpkgs.nixlore.dev>
In-Reply-To: <356079.rc1843557456@nixpkgs.nixlore.dev>
References: <356079@nixpkgs.nixlore.dev> <356079.rc1843557456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356079#discussion_r1845239831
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

I checked the source code yesterday and found no part where they handle comments in the sae password file. If you want to double check [here is the function](https://w1.fi/cgit/hostap/tree/hostapd/config_file.c?h=hostap_2_11#n2340) that parses the sae password file.

> as there appears to be some more complex rules regarding multi-line values that wouldn't be handled by this regex.

Hostapd's config parser does everything on a strict by-line basis, what type of multi-line value are you referring to? I guess you can break up a line using `\` at the end, but that only applies to the main file.

> In addition, I'm just not sure it feels so good to try re-implement the config parsing logic with regex

In principle I agree, however in the specific case of hostapd I don't think we have a choice. Their proprietary configuration file format leaves no room to reuse a parser since everything is custom and non-standard. So regex is probably the best thing we have. I really encourage you to skim over the file I linked and you will understand what I mean - their config parser is essentially one big global state object manipulated by a list of ~550 chained `if .. else if` blocks (further down in that file). There are just no guarantee for anything really, but I guess they don't ever want to refactor so it's likely set in stone forever.

If you know of a more robust way to handle this than regex, I'm of course open to suggestions.
