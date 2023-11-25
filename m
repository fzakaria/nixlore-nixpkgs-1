From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.matchAttrs: Avoid some list allocations when walking structure
Date: Sat, 25 Nov 2023 11:14:15 +0000
Message-ID: <269552.rc1404849904@nixpkgs.nixlore.dev>
In-Reply-To: <269552.rc1404585135@nixpkgs.nixlore.dev>
References: <269552@nixpkgs.nixlore.dev> <269552.rc1404585135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269552#discussion_r1404849904
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -831,6 +831,26 @@ runTests {
>      };
>    };
>  
> +  testMatchAttrsMatchingExact = {
> +    expr = matchAttrs { cpu = { bits = 64; }; } { cpu = { bits = 64; }; };
> +    expected = true;
> +  };

While true, I want to keep the scope of this PR slim.
