From: "ikselven" <ikselven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraria: use config file instead of passing flags
Date: Sun, 07 Dec 2025 20:29:31 +0000
Message-ID: <314621.c3623194693@nixpkgs.nixlore.dev>
In-Reply-To: <314621@nixpkgs.nixlore.dev>
References: <314621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314621#issuecomment-3623194693
X-GitHub-Login: ikselven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set up a Terraria server recently and ended up using the `terraria` module from this PR, though I had to fix a few things to get it to work:

- There is a [bug in the Terraria server](https://forums.terraria.org/index.php?threads/1-4-3-6-server-autocreate-ignores-difficulty-setting.114071/) that causes it to ignore the configuration file completely if the order of the options is not as expected. The lines for `configLines` need to be in the same order as shown in https://terraria.wiki.gg/wiki/Guide:Setting_up_a_Terraria_server#Making_a_configuration_file.
- The seed's type needs to be `types.str`
