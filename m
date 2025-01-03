From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Fri, 03 Jan 2025 04:43:45 +0000
Message-ID: <370450.rc1901462431@nixpkgs.nixlore.dev>
In-Reply-To: <370450.patch.99947385e7c2@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.patch.99947385e7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1901462431
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -64,17 +107,18 @@ buildGoModule rec {
>    ];
>  
>    postInstall = ''
> -    tar --strip 1 --directory $out -xf $webapp \
> -      mattermost/{client,i18n,fonts,templates,config}

We actually depend on this config folder in the NixOS module. It's where the initial Mattermost config comes from.
