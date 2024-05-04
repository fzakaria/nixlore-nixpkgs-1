From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Sat, 04 May 2024 00:34:48 +0000
Message-ID: <307731.c2093917347@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2093917347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have a massive problem. Machines in the state switched from dbus-broker to dbus cannot be rebooted with `reboot` or `systemctl reboot` and need to be hard-reseted. Any GUI crashes and anything relying on polkit breaks as it hangs in startup and is restarted because of the dbus change. I've tested this by simply changing services.dbus.implementation from dbus-broker to dbus 💀 

~~I have a change https://github.com/NixOS/nixpkgs/commit/ea57104adfe1cb7cba00e3553623700b6e1a9333 which prevents dbus from disappearing and completely crashing the desktop but polkit still dies.~~ I think I messed up my testing and accidentally started with dbus and that once worked.
