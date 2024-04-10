From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: unstable-2022-02-03 -> 1.5
Date: Wed, 10 Apr 2024 08:29:05 +0000
Message-ID: <303030.rc1559057819@nixpkgs.nixlore.dev>
In-Reply-To: <303030.patch.7590cd7c82a8@nixpkgs.nixlore.dev>
References: <303030@nixpkgs.nixlore.dev> <303030.patch.7590cd7c82a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303030#discussion_r1559057819
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -70,12 +70,11 @@ in
> [...]
> +  version = "1.5";
>  
> -  src = fetchsvn {
> -    url = "svn://svn.mplayerhq.hu/mplayer/trunk";
> -    rev = "38331";
> -    sha256 = "1vpic8i6zvg0zsy50vhm45ysqag561bpn9jycfbvvwl9ji7l55zi";
> +  src = fetchurl {
> +    url = "http://www.mplayerhq.hu/MPlayer/releases/MPlayer-${version}.tar.xz";

```suggestion
    url = "https://mplayerhq.hu/MPlayer/releases/MPlayer-${version}.tar.xz";
```

just mimicking url from their homepage
