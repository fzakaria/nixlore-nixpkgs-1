From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update pkgs/build-support/coq/default.nix to match new best practices
Date: Mon, 18 Mar 2024 12:34:13 +0000
Message-ID: <294372.c2003794164@nixpkgs.nixlore.dev>
In-Reply-To: <294372@nixpkgs.nixlore.dev>
References: <294372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294372#issuecomment-2003794164
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> currently the most concrete guide is [a page on nix.dev](https://nix.dev/guides/best-practices#with-scopes). i've been working on adding a more concrete guide to nixpkgs itself, but that hasn't been approved yet.

Thanks for providing this link. I have two questions about this: a general one and a technical one.
1. How and why is this the new best practice guide for nixpkgs? Who designed it and by whom is it endorsed? I would expect to see a reference in the main nixpkgs [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) if it were the official best practice.
2. I see in this guide that the only given example of toplevel with is the one for nixpkgs, which makes a lot of sense because it is a moving target, and may be overriden extensively by local derivations with the same names. However with the stability and complementarity between lib and builtins, it looks sensible to use a general with as a way of importing library functions from either (intentionally blurring the difference between the two because functions might jump from one to the other and it looks sensible not to break script just because they do). So if there were an official channel for best practices, I would put this in the balance.
