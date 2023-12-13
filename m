From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `mkPackageOption`
Date: Wed, 13 Dec 2023 15:38:03 +0000
Message-ID: <261702.rc1425534248@nixpkgs.nixlore.dev>
In-Reply-To: <261702.rc1421482054@nixpkgs.nixlore.dev>
References: <261702@nixpkgs.nixlore.dev> <261702.rc1421482054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261702#discussion_r1425534248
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

Right, I forgot about these. While going through the options, I was planning of taking them into consideration later.

Using `mkPackageOption` and specifying `relatedPackages` aren't mutually exclusive - it would probably be trivial to add an extra argument to `mkPackageOption`. 

However, I'm questioning their usecase. Consider these scenarios:

- There's two competing implementations of a package (e.g. heimdal and mit kerberos) -> One is default and the other is marked as an example. No need for `relatedPackages`
- There's different versions of a package (like php above) -> We specify the non-versioned alias as default (or at least `defaultText`) and provide a versioned one as example. The user will most likely understand that there are more versions to be found. `relatedPackages` is not needed.
- There's some sort of `extensions` or `plugins` option, that takes `listOf package`, and we'd like to show possible options -> Depending on the amount of related packages we have, maintaining such a list can become hard and kinda useless at a certain point. It's easy to forget to add an entry to a nixos module everytime you add a related package. It would be better to create package sets like `tmuxPlugins`. Smaller sets might outgrow the reasonable size for `relatedPackages` at some point.

Unless I've missed something, that only leaves the case of when there's 3 or more competing implementations for a module, which seems like a rare occurence.

As a side note, these don't appear on https://search.nixos.org.

If we are to keep them, I think it would be a good idea to go through all the options and make sure to specify it properly where it's relevant, and maybe add a small note in the contribution docs.
