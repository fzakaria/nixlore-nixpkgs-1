From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Tue, 11 Feb 2025 19:31:42 +0000
Message-ID: <381224.c2651874145@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#issuecomment-2651874145
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This currently leads to an evaluation warning because the `libguestfs-appliance` package has a lower version than the `libguestfs` package. It's probably no big deal™ and can be solved once the debian maintainers update their libguestfs package to 1.54.0.

It does matter for libguestfs things that _need_ the appliance, like guestmount. It can work, but isn't guaranteed to. That's actually the reason why I opened #280881.

Unfortunately I think this approach can't work due to the IFD anyways, but it really would be great if we could get the libguestfs appliance building in NixOS properly. Maybe some day :\
