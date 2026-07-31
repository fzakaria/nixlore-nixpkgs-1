From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Fri, 31 Jul 2026 17:44:51 +0000
Message-ID: <342372.rc3692306500@nixpkgs.nixlore.dev>
In-Reply-To: <342372.rc3691932036@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev> <342372.rc3691932036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#discussion_r3692306500
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -1,18 +1,176 @@
> [...]
> +              message = lib.mkOption {
> +                type = lib.types.nonEmptyStr;
> +                description = "The contents of the error message that should be shown upon triggering a false assertion";
> +              };
> +            };
> +          };
> +
> +          # This might be replaced when tagged submodules or similar are available,

Oh yeah, I've missed that. I took a look at the docs for `types.attrTag` but if I understand the docs correctly, I don't think it's a good fit here.

What I want is a type I can use to make `oneOf` "choose the correct branch" just by looking at the contents of the attrset and automatically recognizing that it's a leaf node. But it seems like `types.attrTag` would require each leaf node to be nested inside an attr with a certain name in order to recognize it. I suppose the implementation I'm linking to isn't a whole lot better, requiring a `type` field for every assertion.

I think [`types.record`](https://github.com/NixOS/nixpkgs/pull/334680) is what I'm looking for, I'll update the comment.
