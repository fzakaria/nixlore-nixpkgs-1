From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Sun, 16 Jun 2024 04:45:44 +0000
Message-ID: <310617.rc1641609100@nixpkgs.nixlore.dev>
In-Reply-To: <310617.patch.68bc018ac27d@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.patch.68bc018ac27d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1641609100
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1336,6 +1336,13 @@ self: super: with self; {
>      enablePython = true;
>    });
>  
> +  babeltrace2 = toPythonModule (pkgs.babeltrace2.override {
> +    inherit (self) python;
> +    pythonPackages = self;
> +    enablePython = true;
> +    enableMan = false;

Why not enabling man pages?
