From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llama-swap: init at v137 & llama-swap: init module
Date: Sat, 16 Aug 2025 00:37:00 +0000
Message-ID: <417516.rc2280069275@nixpkgs.nixlore.dev>
In-Reply-To: <417516.patch.98f49fc09497@nixpkgs.nixlore.dev>
References: <417516@nixpkgs.nixlore.dev> <417516.patch.98f49fc09497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417516#discussion_r2280069275
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    inherit version src;
> +
> +    postPatch = ''
> +      substituteInPlace vite.config.ts \
> +        --replace-fail '../proxy/ui_dist' '${placeholder "out"}/ui_dist'
> +    '';
> +
> +    sourceRoot = "source/ui";

```suggestion
    sourceRoot = "${src.name}/ui";
```
