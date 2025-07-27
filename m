From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: init at 361
Date: Sun, 27 Jul 2025 04:16:31 +0000
Message-ID: <423177.rc2233642163@nixpkgs.nixlore.dev>
In-Reply-To: <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
References: <423177@nixpkgs.nixlore.dev> <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423177#discussion_r2233642163
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogh/package.nix b/pkgs/by-name/go/gogh/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      design of Elementary OS, but the project has since grown to
> +      include a variety of unique and beautiful options. Not only does
> +      Gogh work on Linux systems, but it's also compatible with iTerm
> +      on macOS, providing a consistent and visually appealing
> +      experience across platforms.
> +    '';
> +    homepage = "https://github.com/Gogh-Co/Gogh";
> +    changelog = with finalAttrs; "${meta.homepage}/releases/tag/v${version}";

`meta.homepage` is unlikely to change so we should probably just inline in it
```suggestion
    changelog = "https://github.com/Gogh-Co/Gogh/releases/tag/v${finalAttrs.version}";
```
