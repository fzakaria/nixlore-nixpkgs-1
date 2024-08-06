From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Tue, 06 Aug 2024 17:07:23 +0000
Message-ID: <286496.rc1705866501@nixpkgs.nixlore.dev>
In-Reply-To: <286496.r2221836365@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.r2221836365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1705866501
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40114,4 +40114,6 @@ with pkgs;
>    dillo = callPackage ../by-name/di/dillo/package.nix {
>      fltk = fltk13;
>    };
> +
> +  nf-core =  with python3Packages; toPythonApplication nf-core;

This is not needed, since you put that content in the `nf-core/package.nix` file already. I also think that you'd fix the evaluation error if you'd remove this.
