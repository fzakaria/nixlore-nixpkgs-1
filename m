From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docmost: init at 0.5.0
Date: Fri, 29 Nov 2024 13:53:13 +0000
Message-ID: <355762.rc1863558075@nixpkgs.nixlore.dev>
In-Reply-To: <355762.patch.8d607a3c67ce@nixpkgs.nixlore.dev>
References: <355762@nixpkgs.nixlore.dev> <355762.patch.8d607a3c67ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355762#discussion_r1863558075
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docmost/package.nix b/pkgs/by-name/do/docmost/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    hash = "sha256-L3+eUwwoXPUYV9NIuG3MmqZH9gIsQJmu8zGIy/v2oF0=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    faketty pnpm nx run @docmost/editor-ext:build
> +    faketty pnpm build

nit
```suggestion
    faketty pnpm exec nx run @docmost/editor-ext:build
    faketty pnpm run build
```
