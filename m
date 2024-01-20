From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Sat, 20 Jan 2024 18:21:00 +0000
Message-ID: <278522.rc1460591992@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1452713803@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1452713803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460591992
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

Hmmm wait a minute. Wait a minute. We can probably actually fix this properly by forwarding the metadata of the flake input locking into the registry entry. 🤦🏻‍♀️ which would actually do this properly *and* not add to closure size, since we can forward to the flake registry for NIX_PATH. 

The only thing we lose there is *sending* nixpkgs to the new installation automatically so it works offline, rather than just merely putting the metadata in to get the right version lazily.
