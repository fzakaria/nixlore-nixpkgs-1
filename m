From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Add gitlab-rails and gitlab-rake to packages
Date: Wed, 23 Oct 2024 12:13:30 +0000
Message-ID: <350433.rc1812610257@nixpkgs.nixlore.dev>
In-Reply-To: <350433.patch.f12dbbf5310d@nixpkgs.nixlore.dev>
References: <350433@nixpkgs.nixlore.dev> <350433.patch.f12dbbf5310d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350433#discussion_r1812610257
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -279,6 +279,18 @@ in {
>  
>        packages.pages = mkPackageOption pkgs "gitlab-pages" { };
>  
> +      packages.gitlab-rails = mkOption {
> +        type = types.package;
> +        default = gitlab-rails;
> +        description = "The gitlab-rails package to use.";

solution suggested by waffle8946 (tested and working):

```suggestion
        default = gitlab-rails;
        defaultText = "";
        description = "The gitlab-rails package to use.";
```
