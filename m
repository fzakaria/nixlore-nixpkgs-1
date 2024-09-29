From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Sun, 29 Sep 2024 00:09:33 +0000
Message-ID: <345192.c2381031199@nixpkgs.nixlore.dev>
In-Reply-To: <345192@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#issuecomment-2381031199
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hate to say it, but this is a [violation of the `by-name` contract](https://github.com/NixOS/nixpkgs-vet/blob/1724d597cb5060f3fefa83fbfce57977e832aa32/README.md#validity-checks). cc @infinisil for advice on the correct way to handle it, but the one being used for the Darwin SDK rework that seemed okay was to have the package take e.g. a `xenVersion` argument that the `all-packages.nix` calls override appropriately.

It’s also fine to just not be in `by-name`. It’s not expected that every package can currently fit into the schema.
