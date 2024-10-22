From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Tue, 22 Oct 2024 07:02:52 +0000
Message-ID: <350296.rc1810067344@nixpkgs.nixlore.dev>
In-Reply-To: <350296.rc1809347828@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev> <350296.rc1809347828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#discussion_r1810067344
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-pkgconfigitem/default.nix b/pkgs/build-support/make-pkgconfigitem/default.nix
> @@ -51,9 +51,7 @@ let
>      lib.pipe attrs [
>        (lib.mapAttrsToList renderFunc)
>        (builtins.filter (v: v != ""))
> -      (builtins.concatStringsSep "\n")
> -      (section: ''${section}
> -      '')
> +      (lib.concatLines)

looks good to me.
