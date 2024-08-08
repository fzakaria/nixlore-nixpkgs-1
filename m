From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.buildEnv: support extending NIX_PYTHONPATH
Date: Thu, 08 Aug 2024 12:32:08 +0000
Message-ID: <261801.c2275707669@nixpkgs.nixlore.dev>
In-Reply-To: <261801@nixpkgs.nixlore.dev>
References: <261801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261801#issuecomment-2275707669
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answering to https://github.com/NixOS/nixpkgs/pull/326094#issuecomment-2275654601 here to avoid polluting that other thread too much:

> well, I am not sure

Fair point 😆 

Well, let's be more accurate and say it fixed the problem for me while not presenting any incompatibilities, and I tested the fix in depth.

Of course, if you happen to be exporting a `NIX_PYTHONPATH` variable in your devshell, then yes, this will alter the behavior. But if you were doing that, then it's maybe because you were hoping it fixed this problem, so the side effect would still probably be that we'd fix something, which should be a good thing too.

FWIW, in my case I can export that variable in a devshell pointing to python dependencies from nix, and still create a venv, install editable packages on it, and be able to work, mixing all nix and impure dependencies in the venv.

OTOH I can't find a reason why `NIX_PYTHONPATH` should be set instead of prefixed. 🤔
