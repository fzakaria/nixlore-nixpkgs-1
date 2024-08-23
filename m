From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freesasa: init at 2.1.2; python312Packages.freesasa: init at 2.2.1
Date: Fri, 23 Aug 2024 00:20:50 +0000
Message-ID: <330184.rc1728067640@nixpkgs.nixlore.dev>
In-Reply-To: <330184.rc1702424867@nixpkgs.nixlore.dev>
References: <330184@nixpkgs.nixlore.dev> <330184.rc1702424867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330184#discussion_r1728067640
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4590,6 +4590,10 @@ self: super: with self; {
>  
>    freertos-gdb = callPackage ../development/python-modules/freertos-gdb { };
>  
> +  freesasa = callPackage ../development/python-modules/freesasa {
> +    inherit (pkgs) freesasa;
> +  };

No, without this, a top-level package will be overwritten with a python library, and we should not pass pkgs as an argument.
