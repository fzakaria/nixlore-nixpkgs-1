From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cupsd: CUPS cannot resolve mDNS printer addresses via avahi: System error
Date: Fri, 05 Dec 2025 16:48:06 +0000
Message-ID: <395253.c3617684653@nixpkgs.nixlore.dev>
In-Reply-To: <395253@nixpkgs.nixlore.dev>
References: <395253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395253#issuecomment-3617684653
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled services.avahi.nssmdns4 and now everything just works. I don't enable services.resolved. services.avahi.openFirewall is enabled by default when avahi is enabled. No need to install nssmdns since it's [added to the path](https://github.com/NixOS/nixpkgs/blob/88769ebda3de495037eda3b6f29484a07b006017/nixos/modules/services/networking/avahi-daemon.nix#L291) when the option is enabled. I thought we should enable services.avahi.nssmdns4 by default when avahi is enabled.
