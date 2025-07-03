From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nominatim-ui: rewrite packaging to add missing files and add custom config support
Date: Thu, 03 Jul 2025 08:38:18 +0000
Message-ID: <421464.rc2182205899@nixpkgs.nixlore.dev>
In-Reply-To: <421464.rc2180755316@nixpkgs.nixlore.dev>
References: <421464@nixpkgs.nixlore.dev> <421464.rc2180755316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421464#discussion_r2182205899
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
> @@ -1,28 +1,58 @@
> [...]
>    };
>  
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = "${src}/yarn.lock";
> +    hash = "sha256-IqwsXEd9RSJhkA4BONTJT4xYMTyG9+zddIpD47v6AFc=";
> +  };
> +
> +  packageJSON = ./package.json;

Nothing wrong, this file is taken directly from upstream tarball.

I tried without setting `packageJSON` first, but got (I have IFD disabled on my system):

```
error: cannot build '/nix/store/q69ayjaxncypffp8ixd390rzwhrik3lk-source.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
```

Is there any other way to avoid having local copy of `package.json` ?
