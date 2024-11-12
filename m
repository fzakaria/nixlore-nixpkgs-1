From: "bonsairobo" <bonsairobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot change `database_path` for matrix-conduit service
Date: Tue, 12 Nov 2024 03:33:28 +0000
Message-ID: <355318.c2469522624@nixpkgs.nixlore.dev>
In-Reply-To: <355318@nixpkgs.nixlore.dev>
References: <355318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355318#issuecomment-2469522624
X-GitHub-Login: bonsairobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just read through the relevant parts of the [systemd documentation](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html). It sounds like it's not `DynamicUser` but moreso `StateDirectory` that limits where the database may live. The reason for using `DynamicUser` is to prevent recycling user and group IDs which may be used to access files that might get leaked after deleting the user/group that owns them.

I think it would be reasonable to add another option that explicitly allows placing the database in a custom location, so long as that option explicitly documents the security tradeoff.
