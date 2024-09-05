From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwarden-{cli,desktop}: 2024.8.1 -> 2024.8.2, add updateScripts
Date: Thu, 05 Sep 2024 19:20:44 +0000
Message-ID: <339877.rc1746053026@nixpkgs.nixlore.dev>
In-Reply-To: <339877.patch.5a917406275e@nixpkgs.nixlore.dev>
References: <339877@nixpkgs.nixlore.dev> <339877.patch.5a917406275e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339877#discussion_r1746053026
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -195,6 +196,12 @@ in buildNpmPackage rec {
>      })
>    ];
>  
> +  passthru = {
> +    updateScript = nix-update-script {
> +      extraArgs = [ "--commit" "--version=stable" "--version-regex=^desktop-v(.*)$" ];

Does this work for @r-ryantm or does the bot expect the update script not to commit anything?
