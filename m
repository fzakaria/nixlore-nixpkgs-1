From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: switch to buildComposerProject2
Date: Fri, 07 Feb 2025 17:33:46 +0000
Message-ID: <380098.rc1946910238@nixpkgs.nixlore.dev>
In-Reply-To: <380098.rc1946593554@nixpkgs.nixlore.dev>
References: <380098@nixpkgs.nixlore.dev> <380098.rc1946593554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380098#discussion_r1946910238
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
> @@ -16,9 +16,10 @@ php.buildComposerProject (finalAttrs: {
>      hash = "sha256-Zl+6nrgspyg6P9gqYwah81Z6Mtni6nUlCp4gTjJWn9M=";
>    };
>  
> -  vendorHash = "sha256-ZV5GNNtex+yKaMP5KaQkx5EaJRAJSwJjIZOCcXlnVW4=";
> +  vendorHash = "sha256-pCWM1kgk30Au9i8TflrmZXw/PJmo3tdW565BXwncsZU=";
>  
>    postInstall = ''
> +    chmod -R u+w $out/share

mv and rm as on $out is set to read-only during install.
