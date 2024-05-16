From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Thu, 16 May 2024 19:11:02 +0000
Message-ID: <308801.c2116003014@nixpkgs.nixlore.dev>
In-Reply-To: <308801@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#issuecomment-2116003014
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Using `networking.useNetworkd` with this makes the switch hang up on `systemd-networkd-wait-online.service`.
> 
> I think the perl implementation also hangs if it has to wait for `systemd-networkd-wait-online.service` to timeout?
> 
> I include the following in my config to make the service log which interface it's waiting on:
> 
> ```
> systemd.services.systemd-networkd-wait-online.environment.SYSTEMD_LOG_LEVEL = "debug";
> ```

Not for me, I tested it on both and the switch happened on the Perl implementation but hangs on this implementation.
