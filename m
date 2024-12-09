From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 09 Dec 2024 20:11:52 +0000
Message-ID: <357053.c2529346405@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2529346405
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the references to plain `.attrs.sh`, but after thinking about it some more, I'm not sure anymore whether we can actually do it. That's because of this:

https://github.com/NixOS/nixpkgs/blob/22f827a64439c56d89df40dd7594284c7c3de366/pkgs/stdenv/generic/setup.sh#L37-L45

If we only source `$NIX_ATTRS_SH_FILE`, then we wouldn't even get here for the "pointed to wrong location" case - because this file woud have not been sourced and thus `$stdenv` would not be available and the setup script not loaded.

Does this mean we need to wait until minVersion > 2.15, before we can remove depending on `.attrs.sh`? Am I missing anything?
