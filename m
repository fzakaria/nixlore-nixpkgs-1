From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kea: Kea does not behave gracefully without networkd
Date: Wed, 26 Aug 2026 22:46:39 +0000
Message-ID: <396806.c5431985595@nixpkgs.nixlore.dev>
In-Reply-To: <396806@nixpkgs.nixlore.dev>
References: <396806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396806#issuecomment-5431985595
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kea unit does wait for `network-online.target`, which is the user-defined point where the machine's network is up. This is required for Kea to be able to find all interfaces and bind to the necessary IP addresses. It's not great that it starts up and ignores failures like that, but that is something you need to take upstream.

The solution here is to configure `linkConfig.RequiredForOnline` properly with networkd.

https://wiki.nixos.org/wiki/Systemd/networkd#network-online.target
