From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kile: 2.9.93 -> 2.9.94
Date: Sun, 14 Apr 2024 02:08:52 +0000
Message-ID: <299344.rc1564386332@nixpkgs.nixlore.dev>
In-Reply-To: <299344.patch.b22f0e999ec0@nixpkgs.nixlore.dev>
References: <299344@nixpkgs.nixlore.dev> <299344.patch.b22f0e999ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299344#discussion_r1564386332
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32448,7 +32448,7 @@ with pkgs;
>  
>    kid3 = libsForQt5.callPackage ../applications/audio/kid3 { };
>  
> -  kile = libsForQt5.callPackage ../applications/editors/kile { };
> +  kile = qt6Packages.callPackage ../applications/editors/kile { };

Looks like `qt6Packages.callPackage` isn't necessary here, since you've been using `qt6.qtbase` instead of `qtbase`, and that could also apply to `qt6.wrapQtAppsHook`?
