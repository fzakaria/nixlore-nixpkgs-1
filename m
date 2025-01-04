From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase-tools: enable building on node 22
Date: Sat, 04 Jan 2025 00:49:24 +0000
Message-ID: <370752.c2569970949@nixpkgs.nixlore.dev>
In-Reply-To: <370752@nixpkgs.nixlore.dev>
References: <370752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370752#issuecomment-2569970949
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, of course, and also `npm update nan` would need network anyways. I'm just wondering how you generated your patch file: I generated mine by doing `npm update nan` in the repo and then running `git diff`.

I added the override in a fork of firebase-tools then ran `npm run build`. That emitted package.lock and a revised npm-shrinkwrap
 
> Also, is shrinkwrap not the same as package-lock?

shrinkwrap is a superset of package.lock and can be copied/renamed to form a package lock. I had to apply the override in the package.json to get the correct values in the output lockfiles.

EDIT: See later comments. My reasoning wasn't quite correct.
