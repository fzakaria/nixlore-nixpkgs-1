From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `mkPackageOption`
Date: Sat, 16 Dec 2023 14:12:16 +0000
Message-ID: <261702.rc1428820571@nixpkgs.nixlore.dev>
In-Reply-To: <261702.rc1421482054@nixpkgs.nixlore.dev>
References: <261702@nixpkgs.nixlore.dev> <261702.rc1421482054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261702#discussion_r1428820571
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

> But most of the common boilerplate will still be gone

I disagree here, I don't consider duplication/boilerplate necessarily bad.

`package` options don't have much that I'd expect to change soonish, but on the other hand you can configure your editor to implement a small snippet.

Here you need to remember the order of the arguments (and snippets won't help as much since you'd need to write special snippets for e.g. `extraDescription` etc.) where you have a single interface for `mkOption` itself. Also, I'm wondering how prone to misuse this is, a lot of people write e.g. `mkEnableOption "Whether to allow foo"` which results in `Whether to enable Whether to allow foo.` in the description.

But anyways, the decision was made already (even before this PR) and that's not a hill I'd like to die on.

> I wouldn't jump to the conclusion that there is a version restriction. It sounds like it's better suited for a ::: {.warning} comment inside extraDescription.

Fair point.

> that this option is not that useful as things are right now.

Correct. Upon reflecting here I also came to the conclusion that I'm probably a vast minority here, so I'll resolve this now and leave things as they are.

I'll probably resume writing `package = mkOption`, others will fix it up later and that's fine for me.

Anyways, thanks a lot for replying :)
