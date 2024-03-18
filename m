From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: exclude question mark from derivation names
Date: Mon, 18 Mar 2024 22:08:20 +0000
Message-ID: <297042.rc1529348253@nixpkgs.nixlore.dev>
In-Reply-To: <297042.rc1529344992@nixpkgs.nixlore.dev>
References: <297042@nixpkgs.nixlore.dev> <297042.rc1529344992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297042#discussion_r1529348253
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1010,7 +1010,7 @@ rec {
>         => "-nix-store-2g75chlbpxlrqn15zlby2dfh8hr9qwbk-hello-2.10"
>    */
>    sanitizeDerivationName =
> -  let okRegex = match "[[:alnum:]+_?=-][[:alnum:]+._?=-]*";
> +  let okRegex = match "[[:alnum:]+_=-][[:alnum:]+._=-]*";

Oh oops, this was a year-old commit, I may have neglected to test it. So that's embarrassing 😅

I'll mark this as draft and fix it in a bit
