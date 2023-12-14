From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-gate: init at 0.11.3
Date: Thu, 14 Dec 2023 11:53:32 +0000
Message-ID: <273562.rc1426620270@nixpkgs.nixlore.dev>
In-Reply-To: <273562@nixpkgs.nixlore.dev>
References: <273562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273562#discussion_r1426620270
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3399,6 +3399,8 @@ with pkgs;
>  
>    aws-env = callPackage ../tools/admin/aws-env { };
>  
> +  aws-gate = callPackage ../tools/admin/aws-gate { };

Btw. we are going to replace `all-packages.nix` by a new `by-name` structure as detailed in <https://github.com/NixOS/rfcs/blob/c65c8321782b40844167beb48818471f70900d9d/rfcs/0140-simple-package-paths.md>, so you don't need to use `callPackage` here and simply move the `aws-gate` package expression over to `pkgs/by-name/aw/aws-gate/package.nix`.
