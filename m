From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix cross compilation
Date: Mon, 04 Dec 2023 00:00:37 +0000
Message-ID: <270592.rc1413245225@nixpkgs.nixlore.dev>
In-Reply-To: <270592.rc1413187180@nixpkgs.nixlore.dev>
References: <270592@nixpkgs.nixlore.dev> <270592.rc1413187180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270592#discussion_r1413245225
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -223,7 +223,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    disallowedReferences =
> -    lib.optionals (buildPackages.python3Packages.python != python)
> +    lib.optionals (buildPackages.python3Packages.python != python3Packages.python)
>        [ buildPackages.python3Packages.python ];

> Actually, if you try this you will discover that samba does have multiple Pythons in its closure. Fixing that might be out of scope for this PR though.

I am aware, I looked into it right after your comment and noticed the main python3 lib is referenced by the rpath by multiple of the cpython binding libraries from samba.
