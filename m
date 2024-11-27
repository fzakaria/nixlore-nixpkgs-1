From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 3
Date: Wed, 27 Nov 2024 14:10:18 +0000
Message-ID: <335623.r2465056630@nixpkgs.nixlore.dev>
In-Reply-To: <335623@nixpkgs.nixlore.dev>
References: <335623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335623#pullrequestreview-2465056630
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can't find a single error of commission in this PR, meaning that (a) the error rate for this new script is much lower and (b) whatever errors this script produces are going to be errors of omission rather than commission.

I'm willing to merge it given the review.

In particular, given this line in the script:
```
with import <nixpkgs> {};
builtins.attrNames (builtins.removeAttrs lib ["__unfix__" "removeAttrs" "map" "licenses" "fix" "and" "or" "kernel" "options" "meta" "path"])
```
The likely errors are places where `licenses`, `fix`, `and`, `or`, `kernel`, `options`, `meta`, or `path` are actually used in a NixOS module, as the script will skip them. `lib.or` is such a strange beast that I am going to discount that one.

Any file which does not contain these tokens will not have an error, of that I am fairly certain. If a file _does_ contain these tokens, the context needs to be taken into account -- most of the uses are unlikely to be errors.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
