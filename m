From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacious plugins are hard to extend, causing infinite recursion
Date: Wed, 10 Apr 2024 16:41:35 +0000
Message-ID: <303143.c2048019932@nixpkgs.nixlore.dev>
In-Reply-To: <303143@nixpkgs.nixlore.dev>
References: <303143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303143#issuecomment-2048019932
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the quick response! That would be elegant, but I don't see any `audaciousBare` result in my grep of nixpkgs or in the [package index](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=audacious).

Sorry, it is here:
https://github.com/NixOS/nixpkgs/blob/a90b106c96d70cbd9ff53cfa0f8a8a6612e96c36/pkgs/top-level/all-packages.nix#L29932-L29935

Basically you need to do `audacious.override { audacious-plugins = null; };` and this should do the trick.

Considering that we are going to use this in more than one place it probably makes sense to introduce it as a `audacious-bare`, but the result is the same regardless.
