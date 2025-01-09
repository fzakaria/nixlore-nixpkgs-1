From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rssguard: 4.5.3 -> 4.8.1
Date: Thu, 09 Jan 2025 19:58:02 +0000
Message-ID: <367224.rc1909364733@nixpkgs.nixlore.dev>
In-Reply-To: <367224.rc1909011508@nixpkgs.nixlore.dev>
References: <367224@nixpkgs.nixlore.dev> <367224.rc1909011508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367224#discussion_r1909364733
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/rssguard/default.nix b/pkgs/applications/networking/feedreaders/rssguard/default.nix
> @@ -3,33 +3,36 @@
> [...]
> -    wrapGAppsHook3
> -    wrapQtAppsHook
> +    wrapGAppsHook4
> +    kdePackages.wrapQtAppsHook
>    ];
> -  qmakeFlags = [ "CONFIG+=release" ];
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=\"Release\""

this breaks the build, investigating, it sets the flag to `-DCMAKE_BUILD_TYPE:STRING=Release` and that doesn't work
