From: "tohmais" <tohmais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.14
Date: Tue, 29 Apr 2025 03:47:57 +0000
Message-ID: <396716.c2837369956@nixpkgs.nixlore.dev>
In-Reply-To: <396716@nixpkgs.nixlore.dev>
References: <396716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396716#issuecomment-2837369956
X-GitHub-Login: tohmais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably what happened was one of them got pushed to stable and it worked, then an update was pushed to a seperate package like the nvidia drivers which broke it. It could also be that the nvidia drivers are referencing the old kernel package instead of the new one. I’m also using the zen kernel so it’s not a problem specifically for latest

This happened to me on stable nixos, after a recent update to my `flake.lock` file, which I think is probably a very similar scenario to the comment I've quoted. Had to revert to stable default kernel (`pkgs.linuxPackages`) to fix it.
