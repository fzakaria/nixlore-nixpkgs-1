From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sat, 28 Jun 2025 05:41:29 +0000
Message-ID: <403839.rc2173136332@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2157146177@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2157146177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2173136332
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -55,7 +59,7 @@ evalConfig() {
>      local attr=$1
>      shift
>      local script="import ./default.nix { modules = [ $* ];}"
> -    nix-instantiate --timeout 1 -E "$script" -A "$attr" --eval-only --show-trace --read-write-mode --json

You're right about the `--strict`. We've now moved `--strict` out of `local-nix-instantiate` and into `checkExpression.

Not sure what you mean with the `-A "$attr"`.

It seems that now behavior of existing tests is preserved.
