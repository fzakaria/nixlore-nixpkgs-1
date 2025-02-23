From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niri: 25.01 -> 25.02 and refactor
Date: Sun, 23 Feb 2025 01:24:58 +0000
Message-ID: <384183.rc1966645291@nixpkgs.nixlore.dev>
In-Reply-To: <384183.patch.92a55af5c56e@nixpkgs.nixlore.dev>
References: <384183@nixpkgs.nixlore.dev> <384183.patch.92a55af5c56e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384183#discussion_r1966645291
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -116,7 +119,7 @@ rustPlatform.buildRustPackage rec {
>    meta = {
>      description = "Scrollable-tiling Wayland compositor";
>      homepage = "https://github.com/YaLTeR/niri";
> -    changelog = "https://github.com/YaLTeR/niri/releases/tag/v${version}";
> +    changelog = "https://github.com/YaLTeR/niri/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/YaLTeR/niri/releases/tag/${toString finalAttrs.src.tag}";
```
`src.tag` may be `null` if `src` is overriden
