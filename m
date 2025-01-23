From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-initrd: use closureInfo again
Date: Thu, 23 Jan 2025 15:35:30 +0000
Message-ID: <372931.c2610135499@nixpkgs.nixlore.dev>
In-Reply-To: <372931@nixpkgs.nixlore.dev>
References: <372931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372931#issuecomment-2610135499
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The diff looks good to me. How should it be tested? I ran a few nixos tests, since it _looks_ like this is version of making the initrd is the one used there. They all came out fine.
> 
> @mweinelt told me that things that make all nixos tests rebuild ought to go to staging, even if they have small rebuild counts here.

retargeted it at staging and removed pathsFromGraph

I tested it by building my own `initrd` both from a local checkout of nixpkgs and then cherry-picking the changes here and building from that. When comparing the outputs with `diff` they were bit-for-bit identical actually.
