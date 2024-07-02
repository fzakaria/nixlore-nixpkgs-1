From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: add snapper opts
Date: Tue, 02 Jul 2024 13:52:57 +0000
Message-ID: <321237.c2203244470@nixpkgs.nixlore.dev>
In-Reply-To: <321237@nixpkgs.nixlore.dev>
References: <321237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321237#issuecomment-2203244470
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that was completly useless

I think you have a misconception about the module system here. This is a freeform module, which means that undeclared keys are still valid: `freeformType = types.attrsOf (types.oneOf [ (types.listOf safeStr) types.bool safeStr types.number ]);`

> That mean that adding any parameter is a breaking change ?

No, only in freeform modules, and only if the declared type is more restrictive than the generic fallback type.

As for the type to use, if the config only allows integers anyways it makes most sense to use `types.int`, but allowing int or string might be fine as well
