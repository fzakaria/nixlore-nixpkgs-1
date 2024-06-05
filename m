From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Wed, 05 Jun 2024 11:34:34 +0000
Message-ID: <316668.rc1627581739@nixpkgs.nixlore.dev>
In-Reply-To: <316668.rc1623649448@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.rc1623649448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r1627581739
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -254,6 +254,64 @@ let
>        outPath = builtins.path { inherit filter name; path = origSrc; };
>      };
>  
> +  # urlToName : (URL | Path | String) -> String
> +  #
> +  # Transform a URL (or path, or string) into a clean package name.

As a thing more general than a URL? Yes. But here it is literally "a URL, or a path, or a string (a package name, usually)".
