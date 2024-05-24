From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_27: init at 27.0
Date: Fri, 24 May 2024 13:39:27 +0000
Message-ID: <314011.rc1613504120@nixpkgs.nixlore.dev>
In-Reply-To: <314011.patch.c0d0b6579794@nixpkgs.nixlore.dev>
References: <314011@nixpkgs.nixlore.dev> <314011.patch.c0d0b6579794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314011#discussion_r1613504120
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/27.nix b/pkgs/development/libraries/protobuf/27.nix
> @@ -0,0 +1,6 @@
> +{ callPackage, ... } @ args:
> +
> +callPackage ./generic.nix ({
> +  version = "27.0";
> +  hash = "sha256-QVgDGyNTCSYU/rXTMcHUefUGVjwkkjnpq0Kq+eXK/bo=";
> +} // args)

Side note, I think it's kind of unfortunate that we use this "nested callPackage" pattern:

```
nix-repl> lib.functionArgs protobuf_26.override
{ callPackage = false; }
```
