From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: in overlays, pull functions from `self`, not `super`
Date: Thu, 04 Apr 2024 14:28:17 +0000
Message-ID: <300416.rc1551794731@nixpkgs.nixlore.dev>
In-Reply-To: <300416.patch.f4f6188db6c0@nixpkgs.nixlore.dev>
References: <300416@nixpkgs.nixlore.dev> <300416.patch.f4f6188db6c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300416#discussion_r1551794731
X-GitHub-Login: infinisil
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

```suggestion
```

Let's avoid the `callPackage` example entirely for now, since it's a bit confusing (both `self.callPackage` and `super.callPackage` use dependencies from `self`).
