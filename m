From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: link native-messaging-hosts to correct location
Date: Wed, 19 Jun 2024 08:27:17 +0000
Message-ID: <303562.rc1645676936@nixpkgs.nixlore.dev>
In-Reply-To: <303562.patch.296632cf5ea1@nixpkgs.nixlore.dev>
References: <303562@nixpkgs.nixlore.dev> <303562.patch.296632cf5ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303562#discussion_r1645676936
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -52,6 +52,7 @@ let
>      , extraPoliciesFiles ? []
>      , libName ? browser.libName or "firefox" # Important for tor package or the like
>      , nixExtensions ? null
> +    , hasMozSystemDirPatch ? pname != "firefox-bin"

`firefox-beta-bin` & `firefox-devedition-bin` are also worth considering, but beyond that, `wrapFirefox` is used by `firefox-mobile`, `librewolf`, `floorp`, `midori`, `vimb`, `thunderbird`, `thunderbird-bin`, and `betterbird`. It might be better to check whether `browser.patches` exists and includes the relevant patch.
