From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decktape: init at 3.14.0
Date: Mon, 16 Dec 2024 00:15:55 +0000
Message-ID: <357118.rc1885980250@nixpkgs.nixlore.dev>
In-Reply-To: <357118.patch.5cb3a67038e2@nixpkgs.nixlore.dev>
References: <357118@nixpkgs.nixlore.dev> <357118.patch.5cb3a67038e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357118#discussion_r1885980250
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decktape/package.nix b/pkgs/by-name/de/decktape/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  npmDepsHash = "sha256-rahrIhB0GhqvzN2Vu6137Cywr19aQ70gVbNSSYzFD+s=";
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  dontNpmBuild = true;
> +
> +  postPatch = ''
> +    export PUPPETEER_SKIP_DOWNLOAD=1
> +  '';

(Not blocking) Why not

```suggestion
  env.PUPPETEER_SKIP_DOWNLOAD = 1;
```
