From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sat, 23 Nov 2024 09:18:51 +0000
Message-ID: <353651.c2495412759@nixpkgs.nixlore.dev>
In-Reply-To: <353651@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#issuecomment-2495412759
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback and suggestions @snaakey and @girlbossceo! I wonder if we even need to switch off DynamicUser for the socket, or if it would be sufficient to set `serviceConfig.Group` to a configurable group name while leaving `DynamicUser = true;` (and create `users.groups.conduwuit` if it's left to the default value `conduwuit`).

Edit: according to systemd docs, no:

> Note that if User= is specified and the static group with the name exists, then it is required that the static user with the name already exists.

But we do not actually have to switch off `DynamicUser` here. It will automatically use the preallocated user and group id if they exist under that name.

> If a statically allocated user or group of the configured name already exists, it is used and no dynamic user/group is allocated.
