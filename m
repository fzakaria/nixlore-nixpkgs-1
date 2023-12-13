From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `mkPackageOption`
Date: Wed, 13 Dec 2023 22:22:42 +0000
Message-ID: <261702.rc1425946528@nixpkgs.nixlore.dev>
In-Reply-To: <261702.rc1421482054@nixpkgs.nixlore.dev>
References: <261702@nixpkgs.nixlore.dev> <261702.rc1421482054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261702#discussion_r1425946528
X-GitHub-Login: Ma27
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

>  it would probably be trivial to add an extra argument to mkPackageOption.

That's what bothers me about those shortcut functions a bit: if we add a little more, we'll just have another `mkOption`.

> We specify the non-versioned alias as default (or at least defaultText) and provide a versioned one as example. The user will most likely understand that there are more versions to be found. relatedPackages is not needed.

What if you have an interpreter (such as PHP in this example), but want to denote with this option which packages are compatible (e.g. the latest one or oldest one isn't).

> There's two competing implementations of a package (e.g. heimdal and mit kerberos) -> One is default and the other is marked as an example. No need for relatedPackages

For n=2 pkgs, sure.

> Depending on the amount of related packages we have, maintaining such a list can become hard and kinda useless at a certain point. It's easy to forget to add an entry to a nixos module everytime you add a related package. It would be better to create package sets like tmuxPlugins. Smaller sets might outgrow the reasonable size for relatedPackages at some point.

Well, it's not an enum where evaluation will fail with stuff not listed in there. Also, I think that's a case where it's better to describe that drvs from a given prefix are expected rather than listing every single one of them.

> As a side note, these don't appear on https://search.nixos.org.

I assume you mean the option search not the package search that appears by default?
But anyways, it does in the man-page and the HTML, if the nixos.org stuff doesn't, then it's a bug on their end :shrug:
