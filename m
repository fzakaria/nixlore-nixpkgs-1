From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: 0.49.0 -> 0.51.0
Date: Wed, 14 May 2025 17:48:09 +0000
Message-ID: <407079.rc2089447336@nixpkgs.nixlore.dev>
In-Reply-To: <407079.rc2089430000@nixpkgs.nixlore.dev>
References: <407079@nixpkgs.nixlore.dev> <407079.rc2089430000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407079#discussion_r2089447336
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -74,6 +72,11 @@ buildPythonPackage rec {
>      ++ lib.optionals (pythonAtLeast "3.13") [
>        # Fails on RuntimeWarning: coroutine method 'aclose' of 'AsyncStream._iter_events' was never awaited
>        "test_multi_byte_character_multiple_chunks[async]"
> +    ]
> +    ++ lib.optionals lib.optionals (pythonAtLeast "3.13")
> +    && (stdenvNoCC.hostPlatform.isDarwin) [

Sorry, there were merge conflicts from an update and they left trash everywhere. About to fix.
