From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.langgraph*: Ecosystem update 20250207
Date: Sat, 08 Feb 2025 01:11:20 +0000
Message-ID: <378968.rc1947391112@nixpkgs.nixlore.dev>
In-Reply-To: <378968.rc1947387388@nixpkgs.nixlore.dev>
References: <378968@nixpkgs.nixlore.dev> <378968.rc1947387388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378968#discussion_r1947391112
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-checkpoint-duckdb/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-duckdb/default.nix
> @@ -49,10 +46,9 @@ buildPythonPackage rec {
> [...]
>  
>    passthru = {
> -    updateScript = langgraph-sdk.updateScript;
> +    inherit (langgraph-sdk) updateScript;
>  
> -    # multiple tags confuse the bulk updater
> -    skipBulkUpdate = true;
> +    skipBulkUpdate = true; # Broken, see https://github.com/NixOS/nixpkgs/issues/379898

All of the packages you touched had `passthru.skipBulkUpdate` before this change.
