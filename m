From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start on boot
Date: Sat, 28 Dec 2024 16:44:03 +0000
Message-ID: <368262.c2564377371@nixpkgs.nixlore.dev>
In-Reply-To: <368262@nixpkgs.nixlore.dev>
References: <368262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368262#issuecomment-2564377371
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerRockWolf: see this: https://systemd.io/NETWORK_ONLINE/
In essence,

- network-pre.target for services configuring firewalls (to not let any traffic slip through)

- network.target to ensure a service can perform some clean up before the network is brought down

- network-online.target when a service fails to start if offline or doesn't detect when the network comes up
