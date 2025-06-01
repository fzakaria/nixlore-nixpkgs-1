From: "rastarr" <rastarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krusader: file associations missing
Date: Sun, 01 Jun 2025 07:27:42 +0000
Message-ID: <410767.c2926724029@nixpkgs.nixlore.dev>
In-Reply-To: <410767@nixpkgs.nixlore.dev>
References: <410767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410767#issuecomment-2926724029
X-GitHub-Login: rastarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Wittano 

WOW, thank you so so much. worked like a charm for me. 
i have my trusty Krusader back in action.
Thank you again

> I found solution in my configuration. Krusader searches application.menu file in /etc/xdg/menus directory and if it doesn't find, it'll load your application preferences for files(krusader still saves your preferences even doesn't display in GUI). The required file is located in libsForQt5.kservice(not in kdePackages.kservice for some reasons which I don't understand). If you wanna fix your krusader locally create override for the package and add postInstall script which add application. menu:
> 
> patchedKrusader = pkgs.krusader.overrideAttrs {
>     postInstall = ''
>       mkdir -p $out/etc/xdg/menus
>       cp ${pkgs.libsForQt5.kservice}/etc/xdg/menus/applications.menu $out/etc/xdg/menus/applications.menu
>     '';
>   };
> Also, you must has `xdg.menus.enable` is enabled. It's required but you should has enabled because by default it sets on true;
> 
> In general, this isn't a new problem and I found thread on [KDE formu from 2023](https://discuss.kde.org/t/krusader-file-type-associations-not-preserved/1070/2) with similar problem.
> 
> [@rastarr](https://github.com/rastarr) Could you try my solution on your system, and confirm it works or not?
