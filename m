From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `mkPackageOption`
Date: Thu, 14 Dec 2023 07:40:05 +0000
Message-ID: <261702.rc1426347398@nixpkgs.nixlore.dev>
In-Reply-To: <261702.rc1421482054@nixpkgs.nixlore.dev>
References: <261702@nixpkgs.nixlore.dev> <261702.rc1421482054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261702#discussion_r1426347398
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -190,13 +190,8 @@ in {
> [...]
> -      type = types.package;
> -      relatedPackages = [ "php81" "php82" ];
> -      defaultText = "pkgs.php";
> -      description = lib.mdDoc ''
> -        PHP package to use for Nextcloud.
> -      '';
> +    phpPackage = mkPackageOption pkgs "php" {
> +      example = "php82";

> That's what bothers me about those shortcut functions a bit: if we add a little more, we'll just have another mkOption.

That's true. But most of the common boilerplate will still be gone. Maybe it would be possible to reduce the maintaince cost of `mkPackageOption` (and similar) by passing a set of defaults to `mkOption` while also allowing freeform arguments, similar to how it's usually done with special builders that use `mkDerivation`?

> What if you have an interpreter (such as PHP in this example), but want to denote with this option which packages are compatible (e.g. the latest one or oldest one isn't).

I still think this option wouldn't be a good fit. By it's name `relatedPackages`, I wouldn't jump to the conclusion that there is a version restriction. It sounds like it's better suited for a `::: {.warning}` comment inside `extraDescription`.

> I assume you mean the option search not the package search that appears by default?
> But anyways, it does in the man-page and the HTML, if the nixos.org stuff doesn't, then it's a bug on their end 🤷

Yes, I meant the option search. I feel like the fact that it's missing and have not been reported as missing yet could be an indication that this option is not that useful as things are right now. I don't know whether that's due to underutilization or because it's usecase is genuinely limited. But as stated earlier, I suspect it's the latter.
