From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 03:27:43 +0000
Message-ID: <416840.rc2160650481@nixpkgs.nixlore.dev>
In-Reply-To: <416840.rc2160636681@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.rc2160636681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2160650481
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -626,6 +715,10 @@ in
>            The main.cf configuration file as key value set.
>  
>            Null values will not be rendered.
> +
> +          ::: {.tip}
> +          Check `postconf -d` for the default values of all settings.

For some options that makes a lot of sense. But for those whose default value we can easily know ahead of time it's cleaner not to use null.
