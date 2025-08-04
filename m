From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Mon, 04 Aug 2025 01:55:04 +0000
Message-ID: <412768.c3148902284@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-3148902284
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...lib.getExe...

The fact that `lib.getExe` works as it does is not a problem. It's well documented and understood by it's consumers.

> the weakening of the property

I think your point only makes sense in isolation.
This changes `meta` to be a derivation busting self reference. A huge semantic change that I'd like to avoid.
It sets a precedence not just for `meta.mainProgram` but weakens the expected properties of all of `meta`.
