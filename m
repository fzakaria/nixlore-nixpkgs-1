From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Fri, 20 Oct 2023 12:51:00 +0000
Message-ID: <262188.rc1366932829@nixpkgs.nixlore.dev>
In-Reply-To: <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev> <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#discussion_r1366932829
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/sdk-symlink.nix b/pkgs/development/compilers/flutter/sdk-symlink.nix
> @@ -6,6 +6,12 @@ let
>        name = "${flutter.name}-sdk-links";
>        paths = [ flutter flutter.sdk ];
>  
> +      # The final flutter binary is required to be a git repo.

In that case, why not we just remove that check from shared.sh?
It will add require another patch, not sure if that's better or worse than this workaround, though.
