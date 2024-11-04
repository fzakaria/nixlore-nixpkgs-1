From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: parameterize native compilation patch
Date: Mon, 04 Nov 2024 18:32:17 +0000
Message-ID: <353137.rc1828203534@nixpkgs.nixlore.dev>
In-Reply-To: <353137.patch.e0a0fad44dd6@nixpkgs.nixlore.dev>
References: <353137@nixpkgs.nixlore.dev> <353137.patch.e0a0fad44dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353137#discussion_r1828203534
X-GitHub-Login: jian-lin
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

This specific patch changes almost every release so I agree with the idea of moving it to `mkArgs` from `make-emacs.nix`.  However, not putting it in `patches` seems a bit over-engineering to me.  Just my 2 cents.
