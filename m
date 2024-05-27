From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dssat: init at 4.8.2.12
Date: Mon, 27 May 2024 10:16:46 +0000
Message-ID: <315025.r2080581557@nixpkgs.nixlore.dev>
In-Reply-To: <315025@nixpkgs.nixlore.dev>
References: <315025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315025#pullrequestreview-2080581557
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~i don't know off hand what the preferred method for having multiple versions is in the `by-name` hierarchy and i am not seeing any examples when i look over `pkgs/top-level/all-packages.nix`.~ [edit] see: https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions

one thing i noticed is all the files are installed into `bin` which seems undesirable. Without modifying the build system, perhaps can install in `$out/libexec/dssat47/` then either using a symlink or `makeWrapper` link the executable from `$out/bin/dssat47` to  `$out/libexec/dssat47/`. tho that still seems a little hacky, i think that data is usually stored in `$out/shared/pkg-name/`

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages
so the meta sections needs `platforms` which could be unix but looks like it needs to mark aarch64-linux as broken.

note -- i do not have commit access so can not merge a commit and just wanted to give some basic feedback.
