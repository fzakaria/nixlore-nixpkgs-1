From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid: 1.4.1 -> 1.4.2
Date: Sun, 24 Dec 2023 21:27:24 +0000
Message-ID: <276409.rc1435881177@nixpkgs.nixlore.dev>
In-Reply-To: <276409.rc1435847113@nixpkgs.nixlore.dev>
References: <276409@nixpkgs.nixlore.dev> <276409.rc1435847113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276409#discussion_r1435881177
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
> @@ -51,7 +51,7 @@ python3Packages.buildPythonApplication rec {
>    dontWrapGApps = true;
>  
>    installPhase = ''
> -    make install PREFIX=$out USE_SYSTEMD=0
> +    make install DESTDIR=$out PREFIX= USE_SYSTEMD=0

> Yes, PREFIX defaults to /usr which we don't want.

That's why we set it to $out, see also https://github.com/NixOS/nixpkgs/issues/65718
