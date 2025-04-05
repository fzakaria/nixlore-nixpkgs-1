From: "conradkleinespel" <conradkleinespel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/neovim: customRC config didn't apply
Date: Sat, 05 Apr 2025 13:45:48 +0000
Message-ID: <383829.c2780731723@nixpkgs.nixlore.dev>
In-Reply-To: <383829@nixpkgs.nixlore.dev>
References: <383829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383829#issuecomment-2780731723
X-GitHub-Login: conradkleinespel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found out why the configuration didn't apply on my machine and how to fix it.

I had tried adding `neovim` as a package in `users.users.myuser.packages` and `environment.systemPackages`, in addition to having `programs.neovim.configure`. These different config options conflict. Removing `neovim` from user and system packages, the configuration then started applying just fine.

What was not immediately clear to me is that packages are a way to add a binary to NixOS with no configuration where as the `programs` configuration allows adding a program _and_ configuring it. And it seems you can't have both for the same binary.

This was explained on Reddit by another user: https://www.reddit.com/r/NixOS/comments/192j60w/comment/kh4wn4a/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button
