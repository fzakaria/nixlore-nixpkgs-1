From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Tue, 11 Feb 2025 20:47:57 +0000
Message-ID: <381224.c2652033488@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#issuecomment-2652033488
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This currently leads to an evaluation warning because the `libguestfs-appliance` package has a lower version than the `libguestfs` package. It's probably no big deal™ and can be solved once the debian maintainers update their libguestfs package to 1.54.0.
> 
> It does matter for libguestfs things that _need_ the appliance, like guestmount. It can work, but isn't guaranteed to. That's actually the reason why I opened #280881.

Fair point. I've tested the appliance with `guestfish` and partitioning, uploading/downloading files etc., but we can wait for `libguestfs` 1.54.0 to land in Debian before going forward with this to be extra safe. I still think that this approach is better than relying on the infrequently-updated x86-only upstream appliance.
