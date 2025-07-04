From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Fri, 04 Jul 2025 07:00:18 +0000
Message-ID: <420437.rc2184573774@nixpkgs.nixlore.dev>
In-Reply-To: <420437.rc2177752484@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.rc2177752484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2184573774
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cdxj-indexer/default.nix b/pkgs/development/python-modules/cdxj-indexer/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "webrecorder";
> +    repo = "cdxj-indexer";
> +    tag = "v${version}";
> +    hash = "sha256-E3b/IfjngyXhWvRYP9CkQGvBFeC8pAm4KxZA9MwOo4s=";
> +  };
> +
> +  # This upstream performs the questionable practice of pinning transitive
> +  # dependencies to resolve conflicts.

In general we do put our trust in upstream in these things, unless by chance you observe an upstream mistake like with `jsonlines`. It is better in general to do put all declared requirements there, because it is possible in the future one of the dependencies used in the current Nix expression will stop propagate a dependency you depend upon, and cdxj-indexer will break.
