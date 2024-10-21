From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Mon, 21 Oct 2024 18:58:57 +0000
Message-ID: <350296.rc1809347828@nixpkgs.nixlore.dev>
In-Reply-To: <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev> <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#discussion_r1809347828
X-GitHub-Login: SuperSandro2000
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

Not sure about this one
