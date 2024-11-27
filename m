From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: migrate to a static user
Date: Wed, 27 Nov 2024 04:52:11 +0000
Message-ID: <359163.c2502769348@nixpkgs.nixlore.dev>
In-Reply-To: <359163@nixpkgs.nixlore.dev>
References: <359163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359163#issuecomment-2502769348
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s an accepted RFC [specifically advising the use of `DynamicUser` whenever possible](https://github.com/NixOS/rfcs/blob/25c3f524631000b851375e7b96223a56e71cc0e2/rfcs/0052-dynamic-ids.md), and having to add supplementary groups is a standard part of using the ACME module. `DynamicUser` avoids additional unnecessary state management and also dovetails well with the various systemd service hardening options. If you want a static user it’s easy to override the systemd service in your own configuration, but I don’t think that we should regress things for the sake of users not having to learn about systemd features when we gain so many advantages from our deep systemd integration; if anything we should perhaps provide an easier interface to integrate ACME directly with arbitrary services. I also worry this would likely be backwards‐incompatible with existing users of the module in its current state as I don’t know if the owner would be automatically migrated?
