From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 19:30:41 +0000
Message-ID: <416840.rc2162391479@nixpkgs.nixlore.dev>
In-Reply-To: <416840.rc2160670335@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.rc2160670335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2162391479
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -584,6 +514,163 @@ in
> [...]
> +
> +                <https://www.postfix.org/postconf.5.html#relayhost>
> +              '';
> +            };
> +
> +            relay_domains = mkOption {
> +              type = with types; nullOr (listOf str);
> +              default = null;

I think null is probably a better default, to explicitly leave the decision to Postfix, as above.
