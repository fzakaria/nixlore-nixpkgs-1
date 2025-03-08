From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: Explain how to add to the default list
Date: Sat, 08 Mar 2025 19:29:16 +0000
Message-ID: <375079.rc1986139762@nixpkgs.nixlore.dev>
In-Reply-To: <375079.rc1986128682@nixpkgs.nixlore.dev>
References: <375079@nixpkgs.nixlore.dev> <375079.rc1986128682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375079#discussion_r1986139762
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -74,6 +74,18 @@
> [...]
> +
> +          ```nix
> +          i18n.supportedLocales = options.i18n.supportedLocales.default ++ [
> +            "en_US.UTF-8/UTF-8"
> +            "nl_NL.UTF-8/UTF-8"
> +            "nl_NL/ISO-8859-1"
> +          ]
> +          ```

What do you mean? We still have to append if we do

          ```nix
          i18n.supportedLocales = config.i18n.supportedLocales ++ [
            "en_US.UTF-8/UTF-8"
            "nl_NL.UTF-8/UTF-8"
            "nl_NL/ISO-8859-1"
          ]
          ```

(But I agree that would be better than referencing the default.)
