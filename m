From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wvkbd: 0.15 -> 0.16
Date: Wed, 29 Jan 2025 23:12:38 +0000
Message-ID: <377795.rc1934783744@nixpkgs.nixlore.dev>
In-Reply-To: <377795.rc1934732925@nixpkgs.nixlore.dev>
References: <377795@nixpkgs.nixlore.dev> <377795.rc1934732925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377795#discussion_r1934783744
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wv/wvkbd/package.nix b/pkgs/by-name/wv/wvkbd/package.nix
> @@ -10,17 +10,18 @@
> [...]
>    pname = "wvkbd";
> -  version = "0.15";
> +  version = "0.16";
>  
>    src = fetchFromGitHub {
>      owner = "jjsullivan5196";
>      repo = pname;
>      rev = "v${version}";

`rev` can match either a commit, a branch or a tag, while `tag` can only match tags. Basically, this ensures that we always fetch a tag and not accidentally a branch which happens to have the same name.
