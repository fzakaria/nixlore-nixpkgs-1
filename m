From: "irisjae" <irisjae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Passwordless user sudo broken
Date: Thu, 03 Apr 2025 08:47:44 +0000
Message-ID: <380625.c2774925408@nixpkgs.nixlore.dev>
In-Reply-To: <380625@nixpkgs.nixlore.dev>
References: <380625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380625#issuecomment-2774925408
X-GitHub-Login: irisjae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passwordless sudo, ssh, and login finally work with the following NixOS module (add a path to this file to your `imports`). However, making this work was way too difficult in my opinion (it all used to just work).

```
# allow-empty-passwords.nix
{ config, pkgs, ... }
:

	let

	inherit (pkgs .lib) types mkOption mkDefault;
	inherit (types) attrsOf submodule;

	in

	{
	options =
		{
		security .pam .services = 
			mkOption 
			{
			type = attrsOf (submodule { config .allowNullPassword = mkDefault true; });
			}
			;
		services .openssh .settings .PermitEmptyPasswords = 
			mkOption 
			{
			default = "yes";
			}
			;
		}
		;
	}
```

I think it's reasonable that the default for `PermitEmptyPasswords` is set to `no` for ssh, but not letting a user with empty passwords sudo or login seems a bit much. Perhaps a warning should be added?

The commit I suspected in my previous comment is probably not directly relevant. It seems that commit patches some code in PAM that was later removed anyway, so I'm guessing some other change in PAM broke empty passwords.
