From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/coturn: boot-time race causes late-initialised network interfaces to not be usable
Date: Sat, 08 Mar 2025 20:20:58 +0000
Message-ID: <388235.c2708474703@nixpkgs.nixlore.dev>
In-Reply-To: <388235@nixpkgs.nixlore.dev>
References: <388235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388235#issuecomment-2708474703
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with dhcpcd is that as a dhcp client it keeps running in the background, so it is not a good fit for `network-online.target`. Otherwise, a oneshot unit with e.g. `--waitip` would make sense.
