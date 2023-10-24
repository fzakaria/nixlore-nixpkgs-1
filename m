From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hello: "`GLIBC_2.38' not found" when using LD_PRELOAD with the host system's libstdc++ (higher than nixpkgs')
Date: Tue, 24 Oct 2023 08:09:11 +0000
Message-ID: <287764.c1937002637@nixpkgs.nixlore.dev>
In-Reply-To: <287764@nixpkgs.nixlore.dev>
References: <287764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287764#issuecomment-1937002637
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix being dependent on the libstdc++ might be the root of the issue.

True, it should depend on a libstdc++ inside /nix/store. This is definitely a build issue, but the question is whether it originates from the makefiles in the nix repo or the build instructions in the Arch package repository.

Could you try uninstalling nix with pacman and installing it again with [the determinate installer](https://github.com/DeterminateSystems/nix-installer)? It allows you to uninstall very easily again, so if you do want to run the version packaged by Arch, you can still do that later.
