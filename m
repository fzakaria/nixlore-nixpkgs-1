From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: parameterize native compilation patch
Date: Fri, 08 Nov 2024 01:00:25 +0000
Message-ID: <353137.rc1833562447@nixpkgs.nixlore.dev>
In-Reply-To: <353137.rc1828203534@nixpkgs.nixlore.dev>
References: <353137@nixpkgs.nixlore.dev> <353137.rc1828203534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353137#discussion_r1833562447
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -4,8 +4,8 @@
>  }:
>  
>  let
> -  mkArgs = { pname, version, variant, patches ? _: [ ], rev, hash }: {
> -    inherit pname version variant patches;
> +  mkArgs = { pname, version, variant, templateNativeCompDriverOptionsPatch, patches ? _: [ ], rev, hash }: {
> +    inherit pname version variant templateNativeCompDriverOptionsPatch patches;

Why not?

The patch depends on the Emacs source being built.
It looks reasonable to parameterize it.
This is similar to the patches we are using for Emacs 28.
