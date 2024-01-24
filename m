From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Wed, 24 Jan 2024 10:34:25 +0000
Message-ID: <276695.rc1464704089@nixpkgs.nixlore.dev>
In-Reply-To: <276695.rc1464569433@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.rc1464569433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1464704089
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3440,6 +3440,8 @@ with pkgs;
>  
>    azure-cli = callPackage ../tools/admin/azure-cli { };
>  
> +  azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;

You mean `azure-cli` in general should be in `pkgs/by-name`, or `azure-cli-extensions` specifically? I'm not sure how you would archive the latter one without moving all of azure-cli into by-name, and the extensions would still need an entry in all-packages.nix, wouldn't they?

Thanks for your review. :)
