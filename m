From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectmorph: 0.5.2 -> 0.6.1
Date: Thu, 09 Nov 2023 17:05:51 +0000
Message-ID: <266484.rc1388307939@nixpkgs.nixlore.dev>
In-Reply-To: <266484.patch.7628710dc9c5@nixpkgs.nixlore.dev>
References: <266484@nixpkgs.nixlore.dev> <266484.patch.7628710dc9c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266484#discussion_r1388307939
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spectmorph/default.nix b/pkgs/applications/audio/spectmorph/default.nix
> @@ -2,10 +2,10 @@
> [...]
>    pname = "spectmorph";
> -  version = "0.5.2";
> +  version = "0.6.1";
>    src = fetchurl {
> -    url = "https://spectmorph.org/files/releases/${pname}-${version}.tar.bz2";
> -    sha256 = "0yrq7mknhk096wfsx0q3b6wwa2w5la0rxa113di26rrrw136xl1f";
> +    url = "https://github.com/swesterfeld/spectmorph/releases/download/${version}/${pname}-${version}.tar.bz2";
> +    sha256 = "sha256-H/PaczAkjxeu2Q6S/jazZ0PU9oCmhBzsLgbGLusxXm8=";

The SRI-hash (which you are already using) is the preferred way in 2023. But as an addition, all the fields currently gets merged into `hash`, so we can skip a little evaluation moving to that. (But this is not a blocking change request)

```suggestion
    hash = "sha256-H/PaczAkjxeu2Q6S/jazZ0PU9oCmhBzsLgbGLusxXm8=";
```
