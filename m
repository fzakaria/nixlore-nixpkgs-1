From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wsjtx, js8call: unvendor hamlib
Date: Mon, 06 Nov 2023 23:47:17 +0000
Message-ID: <265897.c1797043610@nixpkgs.nixlore.dev>
In-Reply-To: <265897@nixpkgs.nixlore.dev>
References: <265897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265897#issuecomment-1797043610
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and looks good overall. Think you may want to add `-wsjtx` to the `pname` or `version`, not sure which, to match the attribute name and differentiate it from the vanilla hamlib.

Only question I would have is whether it would be better to implement `hamlib/wsjtx.nix` in terms of `(import ./4.nix).overrideAttrs { ... }` for reuse since they are so similar, but that is a bit opinionated and could introduce more dependencies and make things more brittle, so idk.
