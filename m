From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.toPythonApplication: should "remove" propagatedBuildInputs
Date: Mon, 13 Jul 2026 18:16:11 +0000
Message-ID: <302376.c4961164945@nixpkgs.nixlore.dev>
In-Reply-To: <302376@nixpkgs.nixlore.dev>
References: <302376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302376#issuecomment-4961164945
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is very painful: it's basically impossible to safely include `toPythonApplication` apps in a dev shell for Python development, because they cause `PYTHONPATH` in the shell to include modules that might be wildly incompatible with the version of Python you're developing with.

The workarounds linking to this issue seem quite ad-hoc. Perhaps resident nix + python expert @adisbladis can say whether there'd be a tidy way to make `toPythonApplication` handle this now?
