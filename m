From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.matchAttrTag: init
Date: Mon, 13 May 2024 19:25:39 +0000
Message-ID: <304328.rc1598985442@nixpkgs.nixlore.dev>
In-Reply-To: <304328.rc1566252574@nixpkgs.nixlore.dev>
References: <304328@nixpkgs.nixlore.dev> <304328.rc1566252574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304328#discussion_r1598985442
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1726,6 +1728,75 @@ rec {
> [...]
> +    }
> +    => "It's the string Paul"
> +
> +    matchAttrTag "test" { unknown = null; } {
> +      n = number: "It's the number ${toString number}";
> +      s = str: "It's the string ${str}";
> +    }
> +    => error: test: No handler for tag "unknown"

I guess it also wouldn't be very backwards compatible, because any code that asserts for the attribute set to only have one attribute would fail.
