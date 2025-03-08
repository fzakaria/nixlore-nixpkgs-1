From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/coturn: boot-time race causes late-initialised network interfaces to not be usable
Date: Sat, 08 Mar 2025 15:27:17 +0000
Message-ID: <388235.c2708353505@nixpkgs.nixlore.dev>
In-Reply-To: <388235@nixpkgs.nixlore.dev>
References: <388235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388235#issuecomment-2708353505
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  in my opinion it'd be nice for the out-of-box default configuration to not exhibit this race condition.

The service already waits for `network-online.target`, so this boils down to a correct network setup.

For `systemd-networkd` see https://wiki.nixos.org/wiki/Systemd/networkd#network-online.target.
