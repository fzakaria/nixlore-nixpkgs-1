From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Wed, 23 Oct 2024 00:24:55 +0000
Message-ID: <348193.c2430554437@nixpkgs.nixlore.dev>
In-Reply-To: <348193@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#issuecomment-2430554437
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't mind personally if you'd re-add that part.

I liked it too, but with the drop-in method I found, it's a lot easier now to do it correctly yourself

~~But the main reason I removed it is that it's just super specific to the KDE agent, and I found the Qt 5 version to be kinda ugly. I tried to workaround this by introducing a `polkitAgent.package` option, but there are too many differences between even just the main agents that it wouldn't be a good fit here; I plan on making a `security.polkit.agent` option to do basically this instead~~

EDIT: It's way easier than I thought

Most agents (including `polkit-kde-agent-1`) in nixpkgs have a desktop file in /etc/xdg/autostart, which NixOS will load [by default](https://github.com/NixOS/nixpkgs/blob/aa1c556c891efe4b43aa87a2e32df977c389119e/nixos/modules/config/xdg/autostart.nix#L10). This means you can set up Elementary's agent for example with only `environment.systemPackages = [ pantheon.pantheon-agent-polkit ]`
