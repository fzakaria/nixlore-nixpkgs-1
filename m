From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.debug.throwTestFailures`: init
Date: Thu, 12 Jun 2025 17:49:59 +0000
Message-ID: <416207.rc2143324770@nixpkgs.nixlore.dev>
In-Reply-To: <416207.r2922136510@nixpkgs.nixlore.dev>
References: <416207@nixpkgs.nixlore.dev> <416207.r2922136510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416207#discussion_r2143324770
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/check-eval.nix b/lib/tests/check-eval.nix
> @@ -1,10 +1,13 @@
> [...]
>    ];
> -  all = builtins.concatLists (map (f: import (./. + "/${f}.nix")) tests);
> +  failures = builtins.concatLists (map (f: import (./. + "/${f}.nix")) tests);
>  in
> -if all == [ ] then null else throw (builtins.toJSON all)
> +lib.debug.throwTestFailures {
> +  inherit failures;
> +}

```suggestion
  inherit failures;
  description = "check-eval.nix tests";
}
```
