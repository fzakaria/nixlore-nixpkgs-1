From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tuxedo drivers module
Date: Fri, 27 Sep 2024 12:15:14 +0000
Message-ID: <343483.c2379136669@nixpkgs.nixlore.dev>
In-Reply-To: <343483@nixpkgs.nixlore.dev>
References: <343483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343483#issuecomment-2379136669
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagymathev 
It looks like you have pulled in the module files from this PR, but left out all the other files that the module files point to. When you do that, `pkgs/top-level/linux-kernels.nix` doesn't know about `tuxedo-drivers` because `pkgs/top-level/linux-kernels.nix` is from nixpkgs master, not this PR. As `pkgs/top-level/linux-kernels.nix` is not a module, I'm not sure you can just import it like the modules.

To try out this PR, either wait until it is merged into master, or change your nixpkgs version to point to `inputs.tuxedo`. Search online for pinning your nixpkgs version. It should have the URL `github:xaverdh/nixpkgs/tuxedo-drivers`.
