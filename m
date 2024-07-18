From: "sebastianrasor" <sebastianrasor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-touch-detector - Remove opinionated --libnotify in systemd service unit
Date: Thu, 18 Jul 2024 17:40:06 +0000
Message-ID: <328095.c2237147362@nixpkgs.nixlore.dev>
In-Reply-To: <328095@nixpkgs.nixlore.dev>
References: <328095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328095#issuecomment-2237147362
X-GitHub-Login: sebastianrasor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be opposed to removing the service output entirely, here's how I use it currently:
https://github.com/sebastianrasor/nix-config/blob/main/modules%2Fhome-manager%2Fyubikey-touch-detector.nix

~~I also don't really think that we should be making configuration decisions for this program at all. As far as I can tell, this program doesn't have options in NixOS or Home Manager. I would say it would be better to leave out any additional logic for enabling this single configuration option and let people configure it using `$XDG_CONFIG_HOME/yubikey-touch-detector/service.conf`.~~

~~Of course I wouldn't be opposed to implementing options in Home Manager for this, but I think that's outside the scope of this repo (I could be mistaken about that though)~~

Adding configuration options to the `programs.yubikey-touch-detector` module would be the best solution, however in the short term I don't think there's any reason the program should come packaged with an opinionated default which prevents the ability to configure it yourself.
