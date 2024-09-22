From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enable structuredAttrs for vimPlugins
Date: Sun, 22 Sep 2024 23:37:07 +0000
Message-ID: <336042.c2367019069@nixpkgs.nixlore.dev>
In-Reply-To: <336042@nixpkgs.nixlore.dev>
References: <336042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336042#issuecomment-2367019069
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly, I don't know the reason behind those failures, but this should not be merged until this is resolved. We test only a small portion of plugins, which is why I suspect there are even more hidden breakages.

due to structuredAttrs `dependencies` is now passed as an array instead of string, which breaks the neovim test hook bash substitution, ie., neovim sees only one dependency instead of all the dependencies. Should be easy to fix.
