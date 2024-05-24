From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Fri, 24 May 2024 22:45:15 +0000
Message-ID: <313144.rc1614108929@nixpkgs.nixlore.dev>
In-Reply-To: <313144.rc1614032977@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev> <313144.rc1614032977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144#discussion_r1614108929
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -85,7 +94,7 @@ rec {
>      list:
>      if list == [] || length list == 1
>      then list
> -    else tail (lib.concatMap (x: [separator x]) list);
> +    else builtins.tail (lib.concatMap (x: [separator x]) list);

The problem with that is the top-level `let-in` is above the `rec { }` attrset where we define the deprecated `head` and `tail` with warnings... so any unqualified references will refer to those and throw warnings.

(That's why at first I had pulled those deprecated attributes out into a separate attrset that was merged in with `//` before...)

I can access the functions from `lib` instead of `builtins` though if that's preferred
