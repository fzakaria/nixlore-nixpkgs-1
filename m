From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purescript: unbreak package by fixing imports for new mtl
Date: Sun, 21 Jul 2024 19:57:29 +0000
Message-ID: <328896.rc1685803049@nixpkgs.nixlore.dev>
In-Reply-To: <328896.patch.6bdcad109f29@nixpkgs.nixlore.dev>
References: <328896@nixpkgs.nixlore.dev> <328896.patch.6bdcad109f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328896#discussion_r1685803049
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2761,6 +2761,8 @@ self: super: {
>          lib.pipe
>            (super.purescript.overrideScope purescriptOverlay)
>            ([
> +            # https://github.com/purescript/purescript/pull/4547
> +            (appendPatches [./patches/purescript-import-fix.patch])

We generally prefer fetches to be fetched from GitHub via fetchpatch. Is there a reason this is not possible here?
