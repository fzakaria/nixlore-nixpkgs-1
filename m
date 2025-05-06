From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: wrap maintainers attribute to include team members
Date: Tue, 06 May 2025 07:18:56 +0000
Message-ID: <402991.rc2074866821@nixpkgs.nixlore.dev>
In-Reply-To: <402991.patch.92bd74323982@nixpkgs.nixlore.dev>
References: <402991@nixpkgs.nixlore.dev> <402991.patch.92bd74323982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402991#discussion_r2074866821
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -64,7 +62,8 @@ let
>      (lib.lists.unique (
>        builtins.map (pos: lib.strings.removePrefix (toString ../..) pos.file) (
>          builtins.filter (x: x != null) [
> -          (builtins.unsafeGetAttrPos "maintainers" (drv.meta or { }))
> +          ((drv.meta or { }).maintainersPosition or null)
> +          ((drv.meta or { }).teamsPosition or null)

Why not

```suggestion
          (builtins.unsafeGetAttrPos "maintainers" (drv.meta or { }))
          (builtins.unsafeGetAttrPos "teams" (drv.meta or { }))
```

? Ideally we wouldn't add (slight!) extra eval overhead just for CI scripts (which AFAIU check-meta will do).
