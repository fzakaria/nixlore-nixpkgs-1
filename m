From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Sat, 04 May 2024 07:35:03 +0000
Message-ID: <307731.c2094064808@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2094064808
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion would be:  we use the exact same unit file name (dbus.service) instead of using the aliasing.  IThat way we're sure nixos-rebuild `systemctl restart`s (or ignores) it instead of `systemctl stop dbus-broker; systemctl start dbus`.   

Maybe the alias stuff only works one direction?
So it saved us for dbus->dbus-broker  but not the other way around?
