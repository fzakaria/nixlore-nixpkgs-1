From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11]: ci/eval/compare: support optional byName argument
Date: Thu, 08 May 2025 08:09:26 +0000
Message-ID: <405159.rc2079141167@nixpkgs.nixlore.dev>
In-Reply-To: <405159.patch.fe49b3cf3b69@nixpkgs.nixlore.dev>
References: <405159@nixpkgs.nixlore.dev> <405159.patch.fe49b3cf3b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405159#discussion_r2079141167
X-GitHub-Login: numinit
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

These depend on check-meta.nix (in stdenv).

Edit: Since we're not backporting the teams stuff (I don't think) you can leave it as just the unsafeGetAttrPos.
