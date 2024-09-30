From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: `lib.nixpkgs.mkPkgs`
Date: Mon, 30 Sep 2024 14:51:25 +0000
Message-ID: <345459.c2383434624@nixpkgs.nixlore.dev>
In-Reply-To: <345459@nixpkgs.nixlore.dev>
References: <345459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345459#issuecomment-2383434624
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Internally, Nix implements the wiring of inputs using `builtins.fetchTree` and `import` in its internal file `call-flake.nix`. Restricted mode checks don't account for the location of the import _call_ as far as I know, but maybe Hydra does/could add something to the evaluator to make that work for a given flake. So I wouldn't count on this solving that, but it's more likely to make it better than worse.
