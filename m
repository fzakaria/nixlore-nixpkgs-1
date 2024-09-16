From: "Sicheng-Pan" <Sicheng-Pan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Mon, 16 Sep 2024 02:16:36 +0000
Message-ID: <334984.c2351921385@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#issuecomment-2351921385
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I try it with
> 
> ```nix
> let
>   nixpkgsPr = builtins.fetchTarball {
>     url = "https://github.com/Sicheng-Pan/nixpkgs/archive/master.tar.gz";
>     sha256 = "0xiighffwyhis6ni815s6bqcrvhsr3s7c208sq3c4y5p2f1g397w";
>   };
> in
>   {
>       environment.systemPackages = with pkgs; with kdePackages; [
>          ### wallpaper-engine-plugin
>         (callPackage "${nixpkgsPr}/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix" {})
>         qtmultimedia
>         qtwebchannel
>         qtwebengine
>         qtwebsockets
>         (python3.withPackages (python-pkgs: [ python-pkgs.websockets ]))
>         ###
>       ];
>   }
> ```
> 
> It works but it required to add libs in `systemPackages`
> 
> QtWebEngine not work, i don't know why
> 
> I don't know if is a correct usage

It seems the patch no longer works after a recent update. I'm unsure what's the cause and how to fix it right now.
