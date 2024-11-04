From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: parameterize native compilation patch
Date: Mon, 04 Nov 2024 18:28:43 +0000
Message-ID: <353137.rc1828199197@nixpkgs.nixlore.dev>
In-Reply-To: <353137.patch.e0a0fad44dd6@nixpkgs.nixlore.dev>
References: <353137@nixpkgs.nixlore.dev> <353137.patch.e0a0fad44dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353137#discussion_r1828199197
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -75,6 +75,9 @@ in
>      variant = "mainline";
>      rev = "28.2";
>      hash = "sha256-4oSLcUDR0MOEt53QOiZSVU8kPJ67GwugmBxdX3F15Ag=";
> +    templateNativeCompDriverOptionsPatch = builtins.path {
> +      path = ./native-comp-driver-options-28.patch;

IIRC, the motivation of using `builtins.path` is to avoid rebuilds caused by renaming patches.  However, it you do not specify a fixed `name` for `builtins.path`, you cannot avoid those rebuilds.
