From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11]: ci/eval/compare: support optional byName argument
Date: Thu, 08 May 2025 08:12:37 +0000
Message-ID: <405159.rc2079146193@nixpkgs.nixlore.dev>
In-Reply-To: <405159.rc2079141167@nixpkgs.nixlore.dev>
References: <405159@nixpkgs.nixlore.dev> <405159.rc2079141167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405159#discussion_r2079146193
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -41,15 +45,25 @@ let
> [...]
>    relevantFilenames =
>      drv:
>      (lib.lists.unique (
>        builtins.map (pos: lib.strings.removePrefix (toString ../..) pos.file) (
>          builtins.filter (x: x != null) [
> -          (builtins.unsafeGetAttrPos "maintainers" (drv.meta or { }))
> +          ((drv.meta or { }).maintainersPosition or null)
> +          ((drv.meta or { }).teamsPosition or null)

Ah right. I was blinded by all the `or`, assuming it would at least not break. But it would not find the position of the maintainers attr anymore.
