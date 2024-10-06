From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: Adjust `broken` tag
Date: Sun, 06 Oct 2024 10:33:09 +0000
Message-ID: <345906.rc1789019473@nixpkgs.nixlore.dev>
In-Reply-To: <345906.patch.3ebad8b9cd49@nixpkgs.nixlore.dev>
References: <345906@nixpkgs.nixlore.dev> <345906.patch.3ebad8b9cd49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345906#discussion_r1789019473
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -163,7 +164,9 @@ rustPlatform.buildRustPackage {
> [...]
>      maintainers = with lib.maintainers; [ getchoo ];
>      platforms = lib.platforms.linux ++ lib.platforms.darwin;
> -    # this builds on architectures like aarch64, but the launcher itself does not support them yet
> -    broken = !stdenv.hostPlatform.isx86_64;
> +    # This builds on architectures like aarch64, but the launcher itself does not support them yet.
> +    # Darwin does not experience this issue.
> +    # See https://github.com/modrinth/code/issues/776#issuecomment-1742495678
> +    broken = !stdenv.hostPlatform.isx86_64 && stdenv.isLinux;

It would be better to check if it's *not* Darwin, as it is the exception here and theoretically the launcher can build for other platforms

```suggestion
    broken = !stdenv.hostPlatform.isx86_64 && !stdenv.hostPlatform.isDarwin;
```
