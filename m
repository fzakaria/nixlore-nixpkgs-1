From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.6.1 -> 1.7.3
Date: Sat, 23 Mar 2024 14:06:25 +0000
Message-ID: <297984.rc1536638860@nixpkgs.nixlore.dev>
In-Reply-To: <297984.patch.af4164cb914d@nixpkgs.nixlore.dev>
References: <297984@nixpkgs.nixlore.dev> <297984.patch.af4164cb914d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297984#discussion_r1536638860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -286,6 +313,10 @@ let
>        version = testers.testVersion { package = self; command = "HandBrakeCLI --version"; };
>      };
>  
> +    # for convenience
> +    passthru.ffmpeg-hb = ffmpeg-hb;

We can reduce code duplication here by using inherit
