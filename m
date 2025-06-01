From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 01 Jun 2025 18:46:19 +0000
Message-ID: <262427.c2927681719@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-2927681719
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!, this looks like great work, and I wanted to share one thing I have done with my homebridge module (which is much less sophisticated) to improve stability.

I wrote my module as one of this ["named" sub modules](https://github.com/kradalby/dotfiles/blob/master/modules/homebridge.nix), where I can setup different homebridges with different names.

For example `services.homebridges.mqttthings`, where this instance of homebridge runs plugin x, y, z and I have other plugins on another instance.
The original issue for this was that I found that some plugins was quite unstable and not only did they crash my homebridge, but they wiped the state so I had to assign all my things to different rooms every few days. I am unable to find the blog/issue/forum post that tipped me of this, and it might be a non-issue now, but I dont really plan to go back.

This might not be helpful, but figured I'll mention it. I got here because 25.05 broke my setup by deprecating node 18, which I used via node2nix, so I have to revisit my setup anyways.
