From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 15 May 2025 21:47:28 +0000
Message-ID: <406725.c2885128777@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2885128777
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reduced privileges by using a dedicated `nordvpn` user. `DynamicUser=true` behaved inconsistently when I specified the `nordvpn` group, including when I set it only in `SupplementaryGroups=`.

Additionally, the `nordvpnd` source was modified to find helper executables in the `<<pkg>>/bin` directory (and the `PATH`, of course). The `PATH` configured in the systemd unit file now includes only paths to the binaries that are needed.

One more thing, `nordvpnd` failed to recognize the `norduserd` process, even though both ran as the same user, which is incorrect behavior. As far as I know, this only affects notifications for VPN server connection/disconnection. I verified basic connect/disconnect operations using OpenVPN and NordLynx protocols.

Thanks again for the review!

![2025-05-16-002450_hyprshot](https://github.com/user-attachments/assets/5fcfc03b-db4c-4998-a974-0ca1a29bd83e)
