From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Sat, 06 Sep 2025 23:54:21 +0000
Message-ID: <422272.c3263292419@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3263292419
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fear that the changes in nixos might be due to a breaking change in the either type.

To clarify on this point, the changes in nixos are to fix code that is currently broken but that brokenness wasn't noticed because the options aren't rendered into documentation until the `lib` change. Some of it is documentation where the nix code is simply wrong (e.g. the `dconf` module said `example = literalExpression ''…''` without importing that, so the fix is to say `example = lib.literalExpression ''…''`), some of it fixes the documentation to conform to the restrictions in place when building the manual (`pay-respects` used a deprecated function and had a `default` key that referenced something from another module without using `defaultText`, `rspamd` also did the latter), and some was just options that were missing descriptions (`movim` and `tor`).

All of this stuff could be detected by using the repl to poke around at the module structure, but it went unnoticed because none of these options ended up in the documentation manual before. So technically this `either` change could be a breaking change just by exposing buggy code to documentation rendering, but getting those options in the rendered documentation is the whole point of this change.
