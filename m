From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadershark: init at 0.1
Date: Wed, 10 Jan 2024 14:51:55 +0000
Message-ID: <278171.c1884997459@nixpkgs.nixlore.dev>
In-Reply-To: <278171@nixpkgs.nixlore.dev>
References: <278171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278171#issuecomment-1884997459
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why this happens?
> 
> `pkgs.epoxy` exists and ofborg is complaining about not existing, I removed the unused parameters here, local build cache hits because the eval generates the exact same derivations.

You're using an alias: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix#L250-L250.

We don't allow packages in `nixpkgs` to refer to their alias. Changing from `epoxy` to `libepoxy` should fix the issue.
