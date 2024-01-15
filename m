From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Mon, 15 Jan 2024 20:08:38 +0000
Message-ID: <278522.rc1452713803@nixpkgs.nixlore.dev>
In-Reply-To: <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1452713803
X-GitHub-Login: infinisil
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

Needs a comment why this is needed and correct.
