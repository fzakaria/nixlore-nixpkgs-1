From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Sat, 20 Jan 2024 09:27:48 +0000
Message-ID: <278522.rc1460323195@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1452713803@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1452713803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460323195
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-info.nix b/lib/flake-info.nix
> @@ -16,5 +16,8 @@ finalLib: prevLib: # lib overlay
>      versionSuffix =
>        ".${finalLib.substring 0 8 (self.lastModifiedDate or "19700101")}.${self.shortRev or "dirty"}";
>      revisionWithDefault = default: self.rev or default;
> +
> +    isFlake = true;
> +    nixpkgsStorePathString = toString self;

We need some way to inject the dependency to NixOS so we can put the nixpkgs into the resulting closure so the UX of nix-shell and nix shell isn't awful. My last attempt was just injecting it directly into NixOS, but I saw this infrastructure that felt more appropriate.

But now I wonder if injecting it directly into NixOS is the least bad option; the disadvantage of that one is this infrastructure not being reusable and not working for non-flakes, but perhaps that's for the better since it's rather cursed?
