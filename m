From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Fri, 06 Dec 2024 17:30:19 +0000
Message-ID: <351010.c2523811340@nixpkgs.nixlore.dev>
In-Reply-To: <351010@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#issuecomment-2523811340
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the patches are outdated (building `pkgsCross.{mingw32,mingwW64}.python3`)
> 

Correct. The patches Nix uses are pulled from Fedora. Fedora has not updated to 3.12 yet. Most of the bad patches are because of dropping distutils in 3.12. However, that shouldn't stop us from at least enabling 3.11 to cross compile with this change set.

If you specifically build `pkgsCross.mingwW64.python311` it should work with this change in place.
