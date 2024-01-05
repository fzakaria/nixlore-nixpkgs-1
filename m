From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider renaming `backblaze-b2`'s executable to `b2`
Date: Fri, 05 Jan 2024 16:11:57 +0000
Message-ID: <278098.c1878914227@nixpkgs.nixlore.dev>
In-Reply-To: <278098@nixpkgs.nixlore.dev>
References: <278098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278098#issuecomment-1878914227
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A large part of the motivation was compatibility with other distributions who don't have the luxury of ignoring naming conflicts.

Also while in theory multiple executables with the same name can exist with Nix it is still very common to construct a path or symlink tree such that collisions are annoying. For example if you had a build process that would build with b2 then archive to backblaze you would likely have to work around this path conflict.

Overall I still think making the less ambiguous name the default is the best choice. However it would be nice to make it as easy as possible to install with the `b2` name for those who prefer/depend on it. For example maybe we could add support for `backblaze-b2.override { name = "b2"; }`. The default value could remain `backblaze-b2`. (Or even better, is there a common alias helper in nixpkgs? It may be nice to have something like `lib.aliasExecutable "${pkgs.backblaze-b2}/bin/backblaze-b2" "b2"` that can be used for any executable)

But if the majority of people agree that the "upstream" name is best than I am happy to make `b2` the default name. However it has been packaged this way for years without me hearing any other complaints.
