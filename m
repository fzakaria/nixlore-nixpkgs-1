From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/gvariant: Fix error message for unsupported primitives
Date: Tue, 30 Apr 2024 22:46:50 +0000
Message-ID: <308111.rc1585623898@nixpkgs.nixlore.dev>
In-Reply-To: <308111.patch.0b404daeaf37@nixpkgs.nixlore.dev>
References: <308111@nixpkgs.nixlore.dev> <308111.patch.0b404daeaf37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308111#discussion_r1585623898
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -71,7 +71,7 @@ rec {
>      else if isGVariant v then
>        v
>      else
> -      throw "The GVariant type of ${v} can't be inferred.";
> +      throw "The GVariant type of “${builtins.typeOf v}” can't be inferred.";

Is it possible to include the *value* of `v` in this error message? That'd make it much more useful.
