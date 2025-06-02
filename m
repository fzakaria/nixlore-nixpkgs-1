From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 22:11:00 +0000
Message-ID: <379731.c2932684233@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2932684233
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay looks like pinetry is not working with this agent. And that's why I was not getting GUI pop-ups. Also this needs gpg integration.
> 
> @neiza1 you can take a look how gpg-agent module implements it for example. See also https://wiki.archlinux.org/title/GNOME/Keyring#GnuPG_integration

Pinentry seems to provide an option under [programs.gnupg.agent.pinentryPackage](https://github.com/NixOS/nixpkgs/blob/4d31f135bea842966c487f84678841f3ddabf9c4/nixos/modules/programs/gnupg.nix#L71-L82) that we could use to provide perhaps `pinentry-gnome3? I'm not sure if this is our business to set it up but we could if it is deemed necessary.

 `SSH_ASKPASS` might be nice to have, but I did not manage to make it work with `gcr4-ssh-askpass`, which seems to think it's being called directly even if set directly in the variable. I don't think it's even necessary to set it, as other programs such as [programs.seahorse](https://github.com/NixOS/nixpkgs/blob/4d31f135bea842966c487f84678841f3ddabf9c4/nixos/modules/programs/seahorse.nix#L28) seem to handle it.
