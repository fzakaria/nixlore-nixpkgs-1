From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: init at `8.4.240320`
Date: Sat, 30 Mar 2024 20:28:08 +0000
Message-ID: <299777.rc1545492447@nixpkgs.nixlore.dev>
In-Reply-To: <299777@nixpkgs.nixlore.dev>
References: <299777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299777#discussion_r1545492447
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9231,6 +9231,8 @@ with pkgs;
>  
>    icoutils = callPackage ../tools/graphics/icoutils { };
>  
> +  ida-free = libsForQt5.callPackage ../development/misc/ida-free { };

Would it be possible to move the package to `pkgs/by-name/id/ida-free/package.nix` and remove this line? You'd need to prefix all Qt 5 packages with `libsForQt5`, at least.
