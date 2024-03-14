From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox*: fix collisions due to identical `binaryName`
Date: Thu, 14 Mar 2024 13:16:19 +0000
Message-ID: <294971.rc1524862486@nixpkgs.nixlore.dev>
In-Reply-To: <294971.rc1522128154@nixpkgs.nixlore.dev>
References: <294971@nixpkgs.nixlore.dev> <294971.rc1522128154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294971#discussion_r1524862486
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -33,13 +33,16 @@
> [...]
>      version = "124.0b8";
>      applicationName = "Mozilla Firefox Beta";
>      src = fetchurl {
>        url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
>        sha512 = "8f3564169be29a5456c2e3fee22c0fb7146caf4c13770a8c32dd9bcc667410a90135b634598fc243e088c1b078ab31470ceb2fc3557c13221414bf8ba518c67b";
>      };
>  
> +    extraConfigureFlags = [ "--with-app-name=${binaryName}" ];

I did a build of Thunderbird with this change locally, and it seems to be fine. Firefox [defaults the "app name" to the lowercase of the "app base name"](https://github.com/mozilla/gecko-dev/blob/master/js/moz.configure#L30-L36), which itself [defaults to "Firefox"](https://github.com/mozilla/gecko-dev/blob/master/build/moz.configure/init.configure#L1290-L1296).
