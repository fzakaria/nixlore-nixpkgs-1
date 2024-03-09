From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Sat, 09 Mar 2024 12:10:40 +0000
Message-ID: <294194.rc1518563835@nixpkgs.nixlore.dev>
In-Reply-To: <294194.rc1518298218@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev> <294194.rc1518298218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#discussion_r1518563835
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,18 +306,117 @@ rec {
> [...]
> +
> +    # Inputs
> +
> +    1. `newScope` (`AttrSet -> ((AttrSet -> a) | Path) -> AttrSet -> a`)
> +
> +       A function that takes an attribute set `attrs` and returns what ends up as `callPackage` in the output.
> +
> +       Typical values are `callPackageWith` or `(makeScope callPackageWith f).newScope`.

Which is a special case of the second example, and only applies to the top level output of Nixpkgs itself. I try to keep the documentation agnostic to specific implementations. I think we had that discussion over at the Nix manual :) My argument to do it that way is: all of these are pure library functions, they could be used anywhere. So documentation should show how to compose those, not how a particular project happens to deeply embed them, even if it happens to be the parent project.
