From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: 3.4.1 -> cd04b35
Date: Thu, 11 Jan 2024 07:38:29 +0000
Message-ID: <280140.rc1448423212@nixpkgs.nixlore.dev>
In-Reply-To: <280140.patch.1d2a89161dd1@nixpkgs.nixlore.dev>
References: <280140@nixpkgs.nixlore.dev> <280140.patch.1d2a89161dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280140#discussion_r1448423212
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
> @@ -2,23 +2,26 @@
>  
>  buildGoModule rec {
>    pname = "git-lfs";
> -  version = "3.4.1";
> +  # Inclues git compatibility fixes which are in master, but no official release
> +  version = "unstable-2023-01-10";
> +  # This is the commit hash on the upstream repo, used for vendoring
> +  upstreamVersion = "cd04b35";

```suggestion
  upstreamVersion = builtins.substring 0 7 src.rev;
```
