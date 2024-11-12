From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Tue, 12 Nov 2024 19:40:28 +0000
Message-ID: <355271.c2471416310@nixpkgs.nixlore.dev>
In-Reply-To: <355271@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#issuecomment-2471416310
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 great question. This is a problem at the interface between Nix and Nixpkgs. As far as I know, we currently don't have a good way to make explicit that an attribute or package is an alias. Some ideas:

A `meta.isAlias` attribute
 - would require deep-ish evaluation by the CLI, and probably a new function that sets it
 - doesn't work for whole package sets

A special attribute in the package set, e.g. `recurseIntoAttrs { __aliases = ["foo"]; foo = pkgs.foo_2; }`
 - efficient (unless you would derive it from package values, in which case it'd be ~equal)
 - more robust, as an alias that fails to eval would not even be traversed by the CLI
 - perhaps less "intuitive", not being part of the package, but often that's actually _accurate_ because it's the attribute that's to be avoided, not the package
