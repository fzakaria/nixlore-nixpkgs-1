From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use HTTPS sources where possible
Date: Wed, 09 Jul 2025 19:43:26 +0000
Message-ID: <423837.c3053797247@nixpkgs.nixlore.dev>
In-Reply-To: <423837@nixpkgs.nixlore.dev>
References: <423837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423837#issuecomment-3053797247
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was this done manually or with a script? If it was a script, could you post the source so it can be reproduced?

This was done (mostly) manually, it probably could have been automated, but it really wasn't that bad, just tedious.

I started by running `perl -p -i -e 's|url = "http://|url = "https://|g' $(grep -lR 'url = "http://' pkgs)`, looped over every change, added a fake hash, ran `nix-build`, put back original hash, ran `nix-build`... oh, and I only touched .nix files. Oh, and if I wasn't sure where a Nix expression was being used, I didn't touch it. And if the content didn't match, I also dropped those changes.

There was also some discussion in the security channel on Matrix about better ways to do this. I'm sure there must be, I did it the extremely dumb way, but I learned some useful things along the way spelunking through the code.
