From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Thu, 19 Jun 2025 14:20:27 +0000
Message-ID: <403839.rc2157146177@nixpkgs.nixlore.dev>
In-Reply-To: <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2157146177
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -55,7 +59,7 @@ evalConfig() {
>      local attr=$1
>      shift
>      local script="import ./default.nix { modules = [ $* ];}"
> -    nix-instantiate --timeout 1 -E "$script" -A "$attr" --eval-only --show-trace --read-write-mode --json

I'd prefer keeping the `nix-instantiate` as is and provide the additional arguments that you need via `checkExpression`

That change has a subtle altering affect to `checkConfigOutput` like adding `--strict` and removing `-A "$attr`.
That change to the testing framework is probably possible, but i wouldn't change it, if there is no motivation behind that.
