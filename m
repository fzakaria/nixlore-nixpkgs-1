From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Wed, 10 Apr 2024 05:31:15 +0000
Message-ID: <295155.rc1558866319@nixpkgs.nixlore.dev>
In-Reply-To: <295155.patch.b0fcfa88cf11@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.patch.b0fcfa88cf11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1558866319
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/setup-hook.sh b/pkgs/by-name/ha/hare/setup-hook.sh
> @@ -1,9 +1,26 @@
> [...]
> +    HAREFLAGS="${HAREFLAGS-} ${hareDefaultFlags[*]}"
> +    export HAREFLAGS
> +    echoCmd 'HAREFLAGS' "$HAREFLAGS"
> +    makeFlagsArray+=(
> +        HARECACHE="$HARECACHE"
> +        HAREFLAGS="$HAREFLAGS"
> +    )
> +    echoCmd 'makeFlagsArray' "${makeFlagsArray[@]}"

it's unfortunate that plumbing `HAREFLAGS` through to the actual `hare` invocation requires cooperation from every layer (correct me if i'm wrong): not only do we have to call `make HAREFLAGS="$HAREFLAGS"`, but also the project's Makefile needs to be aware of that and invoke hare with `hare $(HAREFLAGS)`. then as more hare projects come along using things other than make (like haredo), we have to make sure each new build tool is properly integrated...

i wonder if we should actually just wrap the `hare` executable so that it appends `$HAREFLAGS` (or even our own `NIX_HAREFLAGS`) directly, and then just let each package/builder do its own thing rather than try to plumb things through each layer cooperatively?
