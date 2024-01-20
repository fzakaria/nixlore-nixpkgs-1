From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Sat, 20 Jan 2024 09:19:51 +0000
Message-ID: <278522.rc1460319561@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1452713803@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1452713803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460319561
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

No, the reasoning for why this is here is written down in the comment itself. Without this attribute, we cannot ship https://github.com/NixOS/nixpkgs/pull/254405. 

That is why we are doing this. Maybe it should be somewhere internal, I'm indifferent about that. But we do need it for good UX in NixOS flake systems. This particular use case does involve copying the whole nixpkgs into the store, unavoidably, since it will wind up in a derivation; it's not intended to be used for imports as we can already do that with pkgs.path, modulesPath, etc etc. 

I'm personally lightly pessimistic about lazy trees getting in, but regardless of my own views on this, it would be annoying to gate the UX improvement that many people want on a new Nix version that will take some time to stabilize and shake out the regressions. 

I do acknowledge this is extremely cursed code that depends on a load of C++nix implementation details and I would like to minimize the amount that it will break in the foreseeable future.
