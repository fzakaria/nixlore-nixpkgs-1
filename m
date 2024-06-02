From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Sun, 02 Jun 2024 20:39:52 +0000
Message-ID: <316668.rc1623649218@nixpkgs.nixlore.dev>
In-Reply-To: <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r1623649218
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -254,6 +254,64 @@ let
> [...]
> +  # urlToName : (URL | Path | String) -> String
> +  #
> +  # Transform a URL (or path, or string) into a clean package name.
> +  urlToName = url_:
> +    let
> +      inherit (builtins) stringLength;
> +      url = toString url_;
> +      base = baseNameOf (lib.removeSuffix "/" (lib.last (lib.splitString ":" url)));

```suggestion
      base = baseNameOf (lib.removeSuffix "/" (lib.last (lib.splitString ":" (toString url))));
```
