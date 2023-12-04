From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `mkPackageOption`
Date: Mon, 04 Dec 2023 22:26:30 +0000
Message-ID: <261702.rc1414582253@nixpkgs.nixlore.dev>
In-Reply-To: <261702.rc1414429619@nixpkgs.nixlore.dev>
References: <261702@nixpkgs.nixlore.dev> <261702.rc1414429619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261702#discussion_r1414582253
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -102,12 +102,7 @@ in
> [...]
>  
> -      package = mkOption {
> -        type = types.package;
> -        default = pkgs.mattermost;
> -        defaultText = lib.literalExpression "pkgs.mattermost";
> -        description = lib.mdDoc "Mattermost derivation to use.";
> -      };
> +      package = mkPackageOption pkgs "mattermostl" { };

Thanks for pointing it out. #272143
