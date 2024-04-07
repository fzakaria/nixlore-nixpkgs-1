From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chatterino2: build with Qt6
Date: Sun, 07 Apr 2024 03:46:13 +0000
Message-ID: <301301.rc1554809442@nixpkgs.nixlore.dev>
In-Reply-To: <301301.patch.943b7323ece9@nixpkgs.nixlore.dev>
References: <301301@nixpkgs.nixlore.dev> <301301.patch.943b7323ece9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301301#discussion_r1554809442
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35811,7 +35811,7 @@ with pkgs;
>      xwaylandSupport = false;
>    };
>  
> -  chatterino2 = libsForQt5.callPackage ../applications/networking/instant-messengers/chatterino2 {
> +  chatterino2 = qt6Packages.callPackage ../applications/networking/instant-messengers/chatterino2 {

Since you've prefixed with `qt6`, I'd recommend you to use `callPackage` directly so it is more compatible with `by-name` migration. See https://nixos.org/manual/nixpkgs/unstable/#sec-language-qt
