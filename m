From: "ymstnt" <ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcast-receiver: init at 1.0.14; nixos/fcast-receiver: init module
Date: Fri, 05 Apr 2024 10:41:41 +0000
Message-ID: <283513.rc1553382540@nixpkgs.nixlore.dev>
In-Reply-To: <283513.rc1530685348@nixpkgs.nixlore.dev>
References: <283513@nixpkgs.nixlore.dev> <283513.rc1530685348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283513#discussion_r1553382540
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcast-receiver/package.nix b/pkgs/by-name/fc/fcast-receiver/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    rev = "b13d0f7e8150c279d377a78f89d338b7fc0f5539";
> +    hash = "sha256-NqOQFEP5MWFNWHj6ZpNCVh8D/4YlNhqA/Db6hdAXepo=";
> +  };
> +
> +  sourceRoot = "${src.name}/receivers/electron";
> +
> +  makeCacheWritable = true;
> +  dontPatchELF = true;

I've cheked, and removed dontPatchELF as it was not needed, probably remained in from testing. makeCacheWritable was needed however, package failed to build without that
