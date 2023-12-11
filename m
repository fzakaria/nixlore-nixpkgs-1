From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.pipe: Avoid creating a scope
Date: Mon, 11 Dec 2023 16:14:57 +0000
Message-ID: <273467.rc1422745141@nixpkgs.nixlore.dev>
In-Reply-To: <273467.rc1422446681@nixpkgs.nixlore.dev>
References: <273467@nixpkgs.nixlore.dev> <273467.rc1422446681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273467#discussion_r1422745141
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -58,9 +58,7 @@ rec {
>       of the next function, and the last function returns the
>       final value.
>    */
> -  pipe = val: functions:
> -    let reverseApply = x: f: f x;
> -    in builtins.foldl' reverseApply val functions;
> +  pipe = builtins.foldl' (x: f: f x);

eta reduction, I suppose, though it seems a bit trivial (ha)
