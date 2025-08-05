From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 05 Aug 2025 19:28:34 +0000
Message-ID: <418848.rc2255155599@nixpkgs.nixlore.dev>
In-Reply-To: <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev> <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#discussion_r2255155599
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    nodejs
> +  ];
> +
> +  missingHashes = ./missing-hashes.json;
> +
> +  offlineCache = yarn-berry.fetchYarnBerryDeps {
> +    inherit (finalAttrs) src missingHashes;
> +    hash = "sha256-8PmXmHaAafmo0NA8B6wm8PBamfScT7xdqWKLie0KMtU=";

```suggestion
    inherit src missingHashes;
    hash = "sha256-8PmXmHaAafmo0NA8B6wm8PBamfScT7xdqWKLie0KMtU=";
```

Don't use `finalAttrs` here because `src` can be overridden, but the `hash` here won't.
