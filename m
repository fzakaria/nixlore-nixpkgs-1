From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.virtualenv-clone: fix tests
Date: Mon, 05 May 2025 21:55:13 +0000
Message-ID: <404248.c2852427277@nixpkgs.nixlore.dev>
In-Reply-To: <404248@nixpkgs.nixlore.dev>
References: <404248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404248#issuecomment-2852427277
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Sigmanificient thanks for the hint, but I don't think I'm comfortable making changes that I can't test. I know I can emulate `aarch64-linux`, but `aarch64-darwin` I assume I can't. (or can I?)

Perfectly valid IMO.

> (also, why would this be a problem _only_ on darwin? it's not like the concept of tempdirs is platform specific or anything, right?)

My understanding of that hook would not fix this error. This is a /tmp permission error, not a $HOME being unset error. This strikes me as a sandbox or configuration issue on that darwin builder. The fix might be to set TMPDIR, I'll look into it.
