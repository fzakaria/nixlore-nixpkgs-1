From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: in overlays, pull functions from `self`, not `super`
Date: Thu, 04 Apr 2024 15:02:53 +0000
Message-ID: <300416.rc1551859920@nixpkgs.nixlore.dev>
In-Reply-To: <300416.rc1551794731@nixpkgs.nixlore.dev>
References: <300416@nixpkgs.nixlore.dev> <300416.rc1551794731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300416#discussion_r1551859920
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
> @@ -51,15 +51,15 @@ self: super:
>    boost = super.boost.override {
>      python = self.python3;
>    };
> -  rr = super.callPackage ./pkgs/rr {
> +  rr = self.callPackage ./pkgs/rr {
>      stdenv = self.stdenv_32bit;
>    };

I left the `callPackage` in originally as a demonstration of pulling a function from `self`. Is there a less confusing example that we can use, perhaps a fetcher (like the `xz` example)?
