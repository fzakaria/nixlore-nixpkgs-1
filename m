From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 19:53:25 +0000
Message-ID: <388463.rc2153054465@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2151829476@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2151829476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2153054465
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,107 +109,209 @@ let
> [...]
> -      mapAttrsToList (protocol: plugins: ''
> -        protocol ${protocol} {
> -          mail_plugins = $mail_plugins ${concatStringsSep " " plugins.enable}
> -        }
> -      '') cfg.mailPlugins.perProtocol
> -    ))
> +        ''
> +          dovecot_config_version = ${cfg.settings.configVersion}

> to avoid nix strings accidentally containing dovecot syntax

I think the only way Nix strings could contain Dovecot syntax is if it was intended by the user... and literally passing the strings from your NixOS config to the Dovecot config sounds like the most sensible default imo - I could run some tests once I get back to working on the rfc-42 branch ^^

The only mention of quoted strings on the Dovecot wiki is the following:

> Extra spaces and tabs are ignored. If you need to use these, put the value inside quotes. The quote character inside a quoted string is escaped with \":

fwiw, looks like Dovecot rolls their own unescape function (`src/lib/strescape.c` in dovecot-core):

```c
char *str_unescape(char *str)
{
	/* @UNSAFE */
	char *dest, *start = str;

	while (*str != '\\') {
		if (*str == '\0')
			return start;
		str++;
	}

	for (dest = str; *str != '\0'; str++) {
		if (*str == '\\') {
			str++;
			if (*str == '\0')
				break;
		}

		*dest++ = *str;
	}

	*dest = '\0';
	return start;
}
```
