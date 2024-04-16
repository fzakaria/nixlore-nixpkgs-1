From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to compile Ada code with Alire and GPRbuild
Date: Tue, 16 Apr 2024 13:12:06 +0000
Message-ID: <303886.c2059060859@nixpkgs.nixlore.dev>
In-Reply-To: <303886@nixpkgs.nixlore.dev>
References: <303886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303886#issuecomment-2059060859
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like gprbuild doesn't find GNAT are you sure it is installed? gprbuild looks for `gnatmake`, so try running `gnatmake -v`. I can't reproduce this (though without home-manager).

Independent of that, I would not recommend installing development tools via your nixos configuration, home-manager or `nix-env`. Since the directory layout of Nix-based distributions is so different from the FHS, compilers and build managers struggle to find dependencies, standard libraries, tools etc. We usually have extra shell code and environment setups that are applied when using `nix-shell`, so it is always recommended to use that.

Outside of a derivaton/`nix-shell` it may or may not work – nixpkgs makes no promises here except for specialized wrappers like `python*WithPackages`.

Is there any specific reason why you can't use nix-shell?
