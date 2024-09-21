From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modrinth-app: 0.7.1 -> 0.8.2
Date: Sat, 21 Sep 2024 23:23:43 +0000
Message-ID: <336494.rc1769671591@nixpkgs.nixlore.dev>
In-Reply-To: <336494.patch.9531d73e83fa@nixpkgs.nixlore.dev>
References: <336494@nixpkgs.nixlore.dev> <336494.patch.9531d73e83fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336494#discussion_r1769671591
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -1,86 +1,55 @@
> [...]
> +  pnpm_9,
> +  turbo,
>    webkitgtk,
>  }:
> -rustPlatform.buildRustPackage {
> +
> +let
> +  pnpm = pnpm_9;

```suggestion
  pnpm = pnpm_9;
  inherit (lib)
    licenses
    maintainers
    platforms
    ;
```
`with lib` is an established anti-pattern that I think we shouldn't proliferate.
