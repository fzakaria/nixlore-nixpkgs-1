From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 03:25:06 +0000
Message-ID: <416840.rc2160648796@nixpkgs.nixlore.dev>
In-Reply-To: <416840.rc2160633584@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.rc2160633584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2160648796
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -584,6 +516,163 @@ in
> [...]
> +            myhostname = mkOption {
> +              type = with types; nullOr types.str;
> +              default = null;
> +              example = "mail.example.com";
> +              description = ''
> +                The fully-qualified domain name of the system.
> +
> +                Leave unset for Postfix to populate this value with the local hostname.

I don't think so. If gethostname() can find a proper fqdn it makes sense to use that. Though I'm not sure what would make that happen.
