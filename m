From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: special case for aws to use go123
Date: Fri, 02 May 2025 22:45:56 +0000
Message-ID: <403761.rc2072217842@nixpkgs.nixlore.dev>
In-Reply-To: <403761.patch.e2a37a73e5c6@nixpkgs.nixlore.dev>
References: <403761@nixpkgs.nixlore.dev> <403761.patch.e2a37a73e5c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403761#discussion_r2072217842
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -96,6 +97,7 @@ let
>  
>    # These are the providers that don't fall in line with the default model
>    special-providers = {
> +    aws = automated-providers.aws.override { mkProviderGoModule = buildGo123Module; };

nit:
might be worth it to add a comment that points out to the PR comment specially for others that might help out down the line.

feel free to add it if you see it fits
