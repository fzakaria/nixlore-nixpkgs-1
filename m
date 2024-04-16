From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cornelis: init at 2024-04-08
Date: Tue, 16 Apr 2024 09:07:08 +0000
Message-ID: <304335.c2058605996@nixpkgs.nixlore.dev>
In-Reply-To: <304335@nixpkgs.nixlore.dev>
References: <304335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304335#issuecomment-2058605996
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think your derivation can be a lot simpler. This worked for me:

I think your code performs an _Import From Derivation_, which is [disallowed in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#import-from-derivation). So running `cabal2nix` and committing the generated file is probably the way to go.

> If you're going to add `cornelis` to `nixpkgs` probably also worth adding the Vim plugin. Something like the following should do it in `pkgs/applications/editors/vim/plugins/overrides.nix`:

Ahhh, that's a great suggestion, thank you. I believe in this case we should set `g:cornelis_use_global_binary = 1` and point the plugin to the right binary. Let me figure out how to do that.

> Oh yeah, sure, you can list me as a co-maintainer.

I'll do that!
