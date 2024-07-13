From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] create categories.nix
Date: Sat, 13 Jul 2024 09:36:34 +0000
Message-ID: <325357.rc1676796571@nixpkgs.nixlore.dev>
In-Reply-To: <325357.rc1668358908@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev> <325357.rc1668358908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357#discussion_r1676796571
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/categories.nix b/lib/categories.nix
> @@ -0,0 +1,949 @@
> [...]
> +     * keep the lists alphabetically sorted;
> +     * test the validity of the format with:
> +         nix-build lib/tests/categories.nix
> +*/
> +{ lib }:
> +
> +let
> +  mainCategories = {

Yes.

We _cannot_ have a surjective mapping (which would mean no non-FreeDesktop.org-matching categories) because Appstream is about apps and we have some very non-apps packages (and Freedesktop.org categorisation is for application launchers even before Appstream).

We are not obliged to have an injective mapping either, as some distinctions can be ignored or not ignored as a policy decision.
