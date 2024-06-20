From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: link native-messaging-hosts to correct location
Date: Thu, 20 Jun 2024 12:32:26 +0000
Message-ID: <303562.rc1647501103@nixpkgs.nixlore.dev>
In-Reply-To: <303562.rc1645676936@nixpkgs.nixlore.dev>
References: <303562@nixpkgs.nixlore.dev> <303562.rc1645676936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303562#discussion_r1647501103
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

That might also trigger for `thunderbird-bin`. How about matching `firefox.*-bin` regex? Should also avoid issues if in the future e.g. a `librewolf-bin` gets added.
