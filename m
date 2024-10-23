From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-tauri.hook: use finalPackage as cargo-tauri
Date: Wed, 23 Oct 2024 19:53:22 +0000
Message-ID: <350002.rc1813445909@nixpkgs.nixlore.dev>
In-Reply-To: <350002.patch.0bf661a12910@nixpkgs.nixlore.dev>
References: <350002@nixpkgs.nixlore.dev> <350002.patch.0bf661a12910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350002#discussion_r1813445909
X-GitHub-Login: getchoo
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

```suggestion
      };
      
      meta = oldAttrs.meta or { } // {
        changelog = "https://github.com/tauri-apps/tauri/releases/tag/tauri-v${finalAttrs.version}";
      };
```
Nitpick, but it would be cool to do this with the changelog as well
