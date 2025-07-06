From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: improve and harden systemd unit
Date: Sun, 06 Jul 2025 01:05:59 +0000
Message-ID: <418722.c3040502466@nixpkgs.nixlore.dev>
In-Reply-To: <418722@nixpkgs.nixlore.dev>
References: <418722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418722#issuecomment-3040502466
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, This just hit our mailserver this morning and it stopped working. I am yet to diagnose why, but login fails when sending mail, and mails are bouncing.

This is fixed in nixos-mailserver. We were still applying the pre start script to the dovecot2 unit, which was just an alias after this change. I've added a compat shim to pick the correct unit now.
