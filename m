From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle-grinder: add updateScript
Date: Fri, 08 Nov 2024 12:31:07 +0000
Message-ID: <336952.rc1834331104@nixpkgs.nixlore.dev>
In-Reply-To: <336952.r2423682676@nixpkgs.nixlore.dev>
References: <336952@nixpkgs.nixlore.dev> <336952.r2423682676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336952#discussion_r1834331104
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/angle-grinder/default.nix b/pkgs/tools/text/angle-grinder/default.nix
> @@ -16,6 +17,10 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-+l0+zaZSPOk4gJLHZ9LFFbYlZ5vkS68Jg2dWPHSkzKw=";
>  
> +  passthru = {
> +    updateScript = gitUpdater { rev-prefix = "v"; };

The gitUpdater can not update `cargoHash`. Use the following instead:

```suggestion
    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
