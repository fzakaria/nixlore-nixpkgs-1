From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: drawio
Date: Tue, 27 May 2025 10:55:08 +0000
Message-ID: <411137.c2912078392@nixpkgs.nixlore.dev>
In-Reply-To: <411137@nixpkgs.nixlore.dev>
References: <411137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411137#issuecomment-2912078392
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi 👋, I'm sorry to read that you have an issue with drawio. It looks like something is going wrong in your build, since `node_modules` doesn't seem to be found in the `configurePhase` before the `fixup` command while it should have been created on [line 60](https://github.com/NixOS/nixpkgs/blob/7c43f080a7f28b2774f3b3f43234ca11661bf334/pkgs/applications/graphics/drawio/default.nix#L60).

Sadly I can't reproduce the issue on my computer, so it will be harder for me to be of any help. However, I may have found something that could explain why yarn isn't creating the `node_modules` folder. Could you try swapping `github:nixos/nixpkgs/nixos-25.05` with `github:darkonion0/nixpkgs/drawio-fix` in your commands and let me know if that resolves the problem?
