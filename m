From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Fri, 01 Dec 2023 17:34:33 +0000
Message-ID: <269551.rc1412399961@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1412396433@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1412396433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1412399961
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -89,6 +89,10 @@ rec {
>          # is why we use the more obscure "bfd" and not "binutils" for this
>          # choice.
>          else                                     "bfd";
> +      # The standard lib directory name on *other* implementations of this system, not nixpkgs'
> +      libDir = if final.isLinux && (final.isx86_64 || final.isMips64 || final.isPower64)
> +               then "lib64"
> +               else "lib";

Not quite the point of the attribute. There are multiple places where a lib directory might go, but this is just about the name of the directory itself. Another way to put it is: what does (non-nixpkgs) glibc expand `$LIB` to on such systems?
