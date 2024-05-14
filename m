From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Tue, 14 May 2024 13:58:51 +0000
Message-ID: <309064.rc1600096056@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1595249685@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1595249685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1600096056
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2664,7 +2664,21 @@ with pkgs;
> [...]
>    };
>  
> -  duckstation = qt6Packages.callPackage ../applications/emulators/duckstation { };
> +  duckstation = callPackage ../by-name/du/duckstation/package.nix {
> +    shaderc = shaderc.overrideAttrs (old: {
> +      patches = (old.patches or [ ]) ++ [
> +        (fetchpatch {
> +          url = "file://${duckstation.src}/scripts/shaderc-changes.patch";

The only technical consideration I will stand upon, is to not put so many details in `all-packages.nix`, and avoid editing it as much as possible (only removing lines is OK of course). I tried to explain how your personal philosophy/vision/ideals imprison you, and don't help you get away from `all-packages.nix`, IMO for no good reason.

I don't mind blocking this PR in order to avoid adding so many lines to `all-packages.nix`. If you had come upon a different reviewer with merge permission that wouldn't have minded this, my world wouldn't have collapsed, but since I'm already a bit invested in this PR, I'm willing to stand on this principle.

> If you are to cite precedents, then I can cite occurrences similar to mine:

That example was written before we had `pkgs/by-name` - before we officially agreed upon to avoid as much as possible modifying `all-packages.nix`.

Besides my above comment, I won't continue the discussion, as I have nothing left to add. I feel you prefer misunderstanding me, instead of acknowledge the subtleties I am trying to layout for you, to help you with your PR.

I wish you best of luck in your future contribution to Nixpkgs, and I hope you'd get along with the community by abandoning your ideals a bit :).
