From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add localNetworkGameTransfers.openFirewall option
Date: Fri, 02 Feb 2024 17:19:09 +0000
Message-ID: <285627.c1924326810@nixpkgs.nixlore.dev>
In-Reply-To: <285627@nixpkgs.nixlore.dev>
References: <285627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285627#issuecomment-1924326810
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked Valve's martino, and they said that the feature uses TCP port 27040, and UDP ports 27031-27036; it also seems they updated the Steam help article accordingly.

In practice, using WireShark, I've only seen Steam use ports TCP 27040 (for game data transfers) and UDP 27036 (for client discovery). UDP ports 27031-27035 never saw any traffic.

I asked martino about whether ports 27031-27035 are actually used, given that we're setting up firewall rules here and wanna be as strict as possible, but they did not get back to me on that yet.

@MinerSebas, I did not need TCP port 27036 to be open - just UDP. Are you sure that's not the case for you?

The [Required ports for Steam](https://help.steampowered.com/en/faqs/view/2EA8-4D75-DA21-31EB) help article mentions that UDP port 27036 is used for Steam Remote Play, and Wireshark seems to think data on port 27036 is used for "Steam In House Steaming Discovery". With that in mind, enforcing `remotePlay.openFirewall` is technically not necessary, since both options can open their respective ports, but opening UDP port 27036 might allow Remote Play clients to be discovered without opening the ports used for actually streaming the game, which might result in confusion - "why does Steam think I can stream, but then when I try to stream gets stuck?"

On the other hand, this being firewall rules, I think I'd be in favor of giving users a choice and documenting this behavior accordingly in both options.
