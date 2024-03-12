From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox*: fix collisions due to identical `binaryName`
Date: Tue, 12 Mar 2024 21:19:48 +0000
Message-ID: <294971.rc1522128154@nixpkgs.nixlore.dev>
In-Reply-To: <294971.patch.57c6062191ff@nixpkgs.nixlore.dev>
References: <294971@nixpkgs.nixlore.dev> <294971.patch.57c6062191ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294971#discussion_r1522128154
X-GitHub-Login: jopejoe1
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

This can probably be directly added to the configureFlags in firefox/common.nix as most of the firefox forks already make use of this, but would need to see how that would affect regular firefox and thunderbird.

 https://github.com/NixOS/nixpkgs/blob/d1b527c802b88719fc76d1e5040a90cafe43edbc/pkgs/applications/networking/browsers/firefox/common.nix#L386
