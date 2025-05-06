From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: wrap maintainers attribute to include team members
Date: Tue, 06 May 2025 07:26:11 +0000
Message-ID: <402991.rc2074877462@nixpkgs.nixlore.dev>
In-Reply-To: <402991.rc2074866821@nixpkgs.nixlore.dev>
References: <402991@nixpkgs.nixlore.dev> <402991.rc2074866821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402991#discussion_r2074877462
X-GitHub-Login: numinit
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

The new maintainers attribute was actually clobbering the original one's position, so it would return check-meta.nix every time rather than the real declaring file. I needed a way to pull the location of the original maintainers (pre-teams concatenation) out of there, and just did the same with teams. If it's written this way, it'll return a position pointing to check-meta.nix.

check-meta.nix is a little counterintuitive, but it's a bunch of // attrset updates that both prefers certain things in the meta and overrides other things in it. Maintainers is written as one of the overrides so I made sure we're holding onto the original.
