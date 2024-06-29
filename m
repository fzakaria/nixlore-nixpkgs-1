From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dockerTools - unable to create image for pkgs.pkgsCross.musl64.hello
Date: Sat, 29 Jun 2024 17:06:09 +0000
Message-ID: <266840.c2198263928@nixpkgs.nixlore.dev>
In-Reply-To: <266840@nixpkgs.nixlore.dev>
References: <266840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266840#issuecomment-2198263928
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's [a great writeup by Tim Cuthbertson](https://gfxmonk.net/2024/01/31/nix-remains-my-superpower.html) including a patch -- essentially, cross-compiling a linux package on darwin means that it uses a darwin filesystem, meaning that symlinks have their own permission modes and are affected by `umask`.
