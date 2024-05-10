From: "pierrot-lc" <pierrot-lc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing lua dependency of the LuaSnip nvim plugin
Date: Fri, 10 May 2024 11:50:35 +0000
Message-ID: <306367.c2104473001@nixpkgs.nixlore.dev>
In-Reply-To: <306367@nixpkgs.nixlore.dev>
References: <306367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306367#issuecomment-2104473001
X-GitHub-Login: pierrot-lc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR has been merged. @pierrot-lc feel free to test :)

Sadly it does not seem to be fixed. The warning is still raised. I think the issue is related to the way luasnip is installed by nix. The dependency `jsregexp` seems to be used [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/lua-modules/generated-packages.nix#L2406) but it is still not found in the lua environment of nvim. I do not fully understand the way lua packages are built, so maybe there's something that I miss somewhere.
