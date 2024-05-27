From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Mon, 27 May 2024 20:16:28 +0000
Message-ID: <313144.rc1616366674@nixpkgs.nixlore.dev>
In-Reply-To: <313144.rc1614032977@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev> <313144.rc1614032977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144#discussion_r1616366674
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

Moved to using `lib.{head,tail}` instead of `builtins.{head,tail}` as requested. As mentioned I don't see how a `let-inherit` would help here since the `head`/`tail` with warnings in the returned recursive attrset would shadow them. Please let me know if I'm missing something, or if there's a different approach you would prefer...
