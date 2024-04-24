From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ssg: init at 0.0.8
Date: Wed, 24 Apr 2024 17:48:26 +0000
Message-ID: <294847.rc1578293525@nixpkgs.nixlore.dev>
In-Reply-To: <294847@nixpkgs.nixlore.dev>
References: <294847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294847#discussion_r1578293525
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41686,6 +41686,8 @@ with pkgs;
>  
>    ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
>  
> +  ssg-cli = with python3Packages; toPythonApplication ssg;

I'm not sure if this warrants adding another attribute with a different name to the package list just to make the executable available. We can achieve this by just including `meta.mainPackage` instead.
