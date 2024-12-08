From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hickory-dns failing due to missing config options and defaults
Date: Sun, 08 Dec 2024 01:45:08 +0000
Message-ID: <362891.c2525374576@nixpkgs.nixlore.dev>
In-Reply-To: <362891@nixpkgs.nixlore.dev>
References: <362891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362891#issuecomment-2525374576
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for the detailed bug report!

i've addressed some of this in <https://github.com/NixOS/nixpkgs/pull/363001>, please do give that a look if you're able.

> 1. Zone definition files: There's no way to configure the files for /var/lib/hickory-dns, and they aren't auto-created either.

it seems you found the way to do that in your example. i would like this to be easier, not sure the best solution.
- is `/etc/zones` a standard of any sort? if that's used by other DNS servers (like bind), that seems a good default.
- if not, could we work with upstream and convince them to search for zones along multiple paths? right now, they hardcode a single default, `/var/named`, into bin/src/lib.rs, and that's not really better w.r.t. the issues you highlight.

> 2. Options that are used in the examples should be added to hickory-dns.nix.

for now i've created <https://github.com/NixOS/nixpkgs/pull/363001> to ensure users can specify options not known to the nixos module. manually enumerating _all_ the config options in the nixos module comes with some downsides -- for example, the bug you report here only occurs because the module manually specified (the wrong type for) `settings.zone`: if the module had specified only `settings`, as a freeform type, you would have been able to put anything you like into the zone field.

explicitly declaring a few of the most commonly used options can help with discoverability though, so it's a balancing act. if you have a proposal for a specific list of options to declare, i'm open to that.

> 3. There should probably be some method of generating keys but that's a different issue.

this part is beyond my knowledge, but i'm happy to review solutions should anyone want to tackle this.
