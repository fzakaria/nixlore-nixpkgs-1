From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage0-posix: move to top-level
Date: Tue, 25 Jun 2024 14:15:40 +0000
Message-ID: <322422.rc1652907747@nixpkgs.nixlore.dev>
In-Reply-To: <322422.patch.64c42e4e9b6d@nixpkgs.nixlore.dev>
References: <322422@nixpkgs.nixlore.dev> <322422.patch.64c42e4e9b6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322422#discussion_r1652907747
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27720,6 +27720,8 @@ with pkgs;
>  
>    smimesign = callPackage ../os-specific/darwin/smimesign { };
>  
> +  stage0-posix = recurseIntoAttrs (callPackage ../os-specific/linux/stage0-posix { });

TODO:
- Now that `stage0-posix` is discoverable, do all of the derivations within it have proper meta attributes? (checks have failed due to missing meta, so this confirms it as an issue)
- Are there extraneous attributes?
