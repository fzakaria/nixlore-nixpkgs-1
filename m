From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Fri, 31 Jul 2026 17:44:04 +0000
Message-ID: <342372.rc3692302105@nixpkgs.nixlore.dev>
In-Reply-To: <342372.rc3691945094@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev> <342372.rc3691945094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#discussion_r3692302105
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -1,18 +1,176 @@
> [...]
> +                        `{ assertion, message }` shape expected by `lib.asserts.checkAssertWarn`.
> +                      '';
> +                    };
> +                  };
> +
> +                  config.__flattened = lib.mkForce (
> +                    let
> +                      assertionItems = collect' (x: lib.isAttrs x && x ? assertion && x ? enable && x ? message) (

Yes. I don't reckon anyone is going to make a branch node containing all of `assertion`, `enable` and `message` at the same time. Could probably make the check yet even stricter by adding `isBool` for `assertion` and `enable`, but at the same time it's probably not a good thing to allow such a branch node.
