From: "shaver" <shaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: less error on default configuration if missing vim on path
Date: Thu, 05 Sep 2024 20:00:44 +0000
Message-ID: <319128.c2332531726@nixpkgs.nixlore.dev>
In-Reply-To: <319128@nixpkgs.nixlore.dev>
References: <319128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319128#issuecomment-2332531726
X-GitHub-Login: shaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to take a crack at it, and it seems like the Right Nix Thing here is to actually pull in all those externals to make `less` be hermetic. On the other hand, those were probably made fake externals for a reason (reducing the dependency graph). In the default NixOS configuration `vim` is installed, I believe, so making the dependency graph bigger wouldn't likely affect most people, just us weirdos who use nvim as vim, or omit vim entirely.

@edolstra @dtzWill are listed in nixpkgs, do you have a preference?
