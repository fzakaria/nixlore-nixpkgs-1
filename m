From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Wed, 13 Aug 2025 08:01:45 +0000
Message-ID: <418848.rc2272424155@nixpkgs.nixlore.dev>
In-Reply-To: <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev> <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#discussion_r2272424155
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    # force sass-embedded to use our own sass instead of the bundled one
> +    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
> +        --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
> +
> +    yarn lindist ${platform}

The platform argument here is ignored.

```suggestion
    yarn dist ${platform}
```
