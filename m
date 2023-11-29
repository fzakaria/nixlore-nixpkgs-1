From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Wed, 29 Nov 2023 13:27:16 +0000
Message-ID: <269551.c1831896002@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1831896002
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m really happy to see this out, I have been waiting that for so long. Just a few questions/remarks:
1. you mentioned a link to documentation. I personally like to put enough information (notably `nix-ld`-related stuff) in the error message, but indeed details about how to package a binary might be helpful. I made a quite detailed answer [here](https://unix.stackexchange.com/questions/522822/different-methods-to-run-a-non-nixos-executable-on-nixos) (that got quite some attention), feel free to use if it can help somehow.
2. Is there any reason we don't directly use `nix-ld` by default, printing the above error message if, e.g. `NIX_LD_ENABLE` is not configured? This way the user could directly enable it with `export NIX_LD_ENABLE=true` without being impure by default?

And maybe at some points we could also consider something similar for `/bin/bash`? (i.e. enable it only if `NIX_LD_ENABLE` is set to true for instance)
