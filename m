From: "404Wolf" <404Wolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Mailsy
Date: Wed, 07 Aug 2024 04:22:43 +0000
Message-ID: <331854.c2272589959@nixpkgs.nixlore.dev>
In-Reply-To: <331854@nixpkgs.nixlore.dev>
References: <331854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331854#issuecomment-2272589959
X-GitHub-Login: 404Wolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, appreciate it. I was trying to figure out the process of packaging it myself , The package seemed useful but still wasn't available for some reason.I actually used homebrew or linuxbrew to get it but it's just better to be able to have one package manager do it for me and that is kinda the appeal for nix in my eyes.Thank you again for the support.

Yeah, nix is great for a lot of reasons, consistency is definitely one of them. The issue here was that it wanted to access a file from the source's directory, which would be in the nix store (which is read only). Unfortunately to solve that I just had to patch it to change where it loads the `account.json` from.
