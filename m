From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix switching from dbus-broker to dbus
Date: Mon, 06 May 2024 19:05:52 +0000
Message-ID: <309068.c2096715682@nixpkgs.nixlore.dev>
In-Reply-To: <309068@nixpkgs.nixlore.dev>
References: <309068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309068#issuecomment-2096715682
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This did not fix the issue for me. At least not when going from a nixpkgs-unstable  checkout with `dbus-broker` still enabled by default to a nixpkgs-unstable checkout with `dbus` enabled by default + this fix. `dbus-broker.service` still got stopped.


this is because the `dbus-broker.service` alias doesn't exist in the original configuration.

I think we can't fix this properly without telling people to `nixos-rebuild boot`. 


For the record i did a `nixos-rebuild switch` from `2fd19c8` (which was still on `dbus-broker`  to `ee4a6e0` (which includes this PR)
