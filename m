From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purescript: unbreak package by fixing imports for new mtl
Date: Mon, 22 Jul 2024 11:34:42 +0000
Message-ID: <328896.rc1686404966@nixpkgs.nixlore.dev>
In-Reply-To: <328896.rc1685803049@nixpkgs.nixlore.dev>
References: <328896@nixpkgs.nixlore.dev> <328896.rc1685803049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328896#discussion_r1686404966
X-GitHub-Login: Profpatsch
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

When I did these, I hadn’t checked whether they are upstreamable yet.
