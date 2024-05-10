From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appropriate package guidelines, for package requests
Date: Fri, 10 May 2024 04:56:04 +0000
Message-ID: <310220.c2103863489@nixpkgs.nixlore.dev>
In-Reply-To: <310220@nixpkgs.nixlore.dev>
References: <310220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310220#issuecomment-2103863489
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * that it's actively maintained and using modern libraries.

I'll point out that this is not (AFAIK) a prerequisite for nixpkgs.
However, electron is a special case in that it basically ships a browser (chromium).
Old versions of electron use EOL versions of chromium that are _known insecure_.
We should not add _known insecure_ packages into nixpkgs.
The only versions we have in the repo are electron 27 to 30, everything older has been dropped:
https://github.com/NixOS/nixpkgs/blob/c669412a552f31c45adad47894e7fd6a8698e53f/pkgs/top-level/aliases.nix#L308-L314


As far as actual guidelines, this is the section we currently have:
https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package
This could be improved to explicitly discourage adding insecure packages.
