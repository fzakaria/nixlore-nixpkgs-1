From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Mon, 23 Sep 2024 14:05:57 +0000
Message-ID: <343919.rc1771512810@nixpkgs.nixlore.dev>
In-Reply-To: <343919.patch.fafffddcf966@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev> <343919.patch.fafffddcf966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#discussion_r1771512810
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      "-DGMT_INSTALL_TRADITIONAL_FOLDERNAMES:BOOL=FALSE"
> +      "-DGMT_ENABLE_OPENMP:BOOL=TRUE"
> +      "-DGMT_INSTALL_MODULE_LINKS:BOOL=FALSE"
> +      "-DLICENSE_RESTRICTED=LGPL" # "GPL" and "no" also valid
> +    ]
> +    ++ (
> +      with stdenv;
> +      lib.optionals (!isDarwin) [

I'm unsure about the utility of `with stdenv` here:
```suggestion
      lib.optionals (!stdenv.isDarwin) [
```
