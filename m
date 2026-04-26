From: "Ivorforce" <Ivorforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Sun, 26 Apr 2026 07:51:27 +0000
Message-ID: <369997.c4321565334@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-4321565334
X-GitHub-Login: Ivorforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you are basically saying python 3.11 should have priority and masking the other two.

... which is completely acceptable, and totally expected with how python works. 
As long as the versioned aliases separately exist (e.g. `python3.8`, `python3.9`), it's a workable and expected environment. There is no need for a global `python` alias, and I do not expect it to be set at all by Nix (without asking it to anyway).

This is especially important because python versions are not perfectly backwards or forwards compatible. You can basically regard them as completely different languages — a project that works in python 3.6 might not work in python 3.13, and vice versa. Sure, they're doing their best at compat, but it's not always possible. Putting them in a (conflicting) `python` alias is just 'factually wrong'.
