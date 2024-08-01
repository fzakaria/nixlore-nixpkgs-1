From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.tree-sitter-languages
Date: Thu, 01 Aug 2024 08:01:39 +0000
Message-ID: <331260.c2262303839@nixpkgs.nixlore.dev>
In-Reply-To: <331260@nixpkgs.nixlore.dev>
References: <331260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331260#issuecomment-2262303839
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not a build failure, but an evaluation failure. If you want to make `textual` not depend on `tree-sitter0_21`, you need to figure out where does this dependency comes from, and try to remove it. The reason we disabled `tree-sitter0_21` is documented in the code:

https://github.com/NixOS/nixpkgs/blob/a4b56f9941b41ab6520767823dea941b6b9162eb/pkgs/development/python-modules/tree-sitter0_21/default.nix#L16-L17

Note that although the issue is fixed, we intentionally provide an expression for `tree-sitter0_21`, so that we can build `tree-sitter-languages` with it. See also:

https://github.com/NixOS/nixpkgs/blob/a4b56f9941b41ab6520767823dea941b6b9162eb/pkgs/development/python-modules/tree-sitter-languages/default.nix#L40-L43

You can work around this issue by using `python311Packages` instead, or try to be creative and make `python312Packages.tree-sitter-languages` depend on the latest `tree-sitter` (and not `tree-sitter0_21`), by fixing the upstream issue https://github.com/grantjenks/py-tree-sitter-languages/issues/67 . Good luck!
