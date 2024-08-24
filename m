From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.apt: init at 2.8.0
Date: Sat, 24 Aug 2024 17:26:09 +0000
Message-ID: <337048.rc1730046983@nixpkgs.nixlore.dev>
In-Reply-To: <337048.patch.34dbd5378138@nixpkgs.nixlore.dev>
References: <337048@nixpkgs.nixlore.dev> <337048.patch.34dbd5378138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337048#discussion_r1730046983
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -719,6 +719,10 @@ self: super: with self; {
>  
>    apsw = callPackage ../development/python-modules/apsw { };
>  
> +  apt = callPackage ../development/python-modules/apt {
> +     apt = pkgs.apt;

Maybe make `python-modules/apt` take `pkgs` and use `pkgs.apt` in `buildInputs` ?
