From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Mon, 11 Mar 2024 09:34:10 +0000
Message-ID: <291176.rc1519400967@nixpkgs.nixlore.dev>
In-Reply-To: <291176.rc1519057214@nixpkgs.nixlore.dev>
References: <291176@nixpkgs.nixlore.dev> <291176.rc1519057214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291176#discussion_r1519400967
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1926,6 +1926,8 @@ with pkgs;
>  
>    kubevirt = callPackage ../tools/virtualization/kubevirt { };
>  
> +  lastversion = with python3Packages; toPythonApplication lastversion;

The trade-off is that people would have to override `python3Packages` to override `pkgs.lastversion`'s dependencies, but that's actually cleaner that relying on the assumption .that they all comes from `pkgs.python3Packages`.
