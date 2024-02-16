From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Fri, 16 Feb 2024 04:42:32 +0000
Message-ID: <288841.rc1491950177@nixpkgs.nixlore.dev>
In-Reply-To: <288841.patch.c3083158d345@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.patch.c3083158d345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1491950177
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19293,6 +19293,10 @@ with pkgs;
>  
>    indent = callPackage ../development/tools/misc/indent { };
>  
> +  inochi-creator = callPackage ../applications/misc/inochi2d/creator.nix { };
> +
> +  inochi-session = callPackage ../applications/misc/inochi2d/session.nix { };
> +

```suggestion
  inherit (callPackages ../applications/misc/inochi2d { })
    inochi-creator inochi-session;

```

And create `inochi2d/default.nix` to export these two attributes. That will be allowed
