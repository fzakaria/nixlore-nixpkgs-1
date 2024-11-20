From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network: Fix cycle dependency causing race of netdev and address configuration
Date: Wed, 20 Nov 2024 20:55:32 +0000
Message-ID: <352523.c2489525484@nixpkgs.nixlore.dev>
In-Reply-To: <352523@nixpkgs.nixlore.dev>
References: <352523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352523#issuecomment-2489525484
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I just gave it a try and it seems to be working, amazing!
Before applying your suggested fix (removing `partOf=`), a simple `systemctl restart network-setup` would completely break my router (as in, it needed a reboot because every interface is left unconfigured). After, the connection goes down for a couple of seconds and everything goes back to normal.
