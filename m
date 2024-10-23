From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-tauri.hook: use finalPackage as cargo-tauri
Date: Wed, 23 Oct 2024 20:54:59 +0000
Message-ID: <350002.rc1813552721@nixpkgs.nixlore.dev>
In-Reply-To: <350002.rc1813445909@nixpkgs.nixlore.dev>
References: <350002@nixpkgs.nixlore.dev> <350002.rc1813445909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350002#discussion_r1813552721
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
> @@ -12,63 +12,70 @@
> [...]
> +  finalAttrs: prevAttrs: {
> +    passthru = {
> +      # See ./doc/hooks/tauri.section.md
> +      hook = callPackage ./hook.nix { cargo-tauri = finalAttrs.finalPackage; };
> +
> +      tests = {
> +        setupHooks = callPackage ./test-app.nix { cargo-tauri = finalAttrs.finalPackage; };
> +      };

We could essentially move the entire meta into the `overrideAttrs`... Is that fine?
