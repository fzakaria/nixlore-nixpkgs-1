From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyglet: fix ffmpeg dependency
Date: Sat, 27 Apr 2024 14:10:18 +0000
Message-ID: <307023.rc1581836730@nixpkgs.nixlore.dev>
In-Reply-To: <307023.patch.9a6ef9d6316f@nixpkgs.nixlore.dev>
References: <307023@nixpkgs.nixlore.dev> <307023.patch.9a6ef9d6316f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307023#discussion_r1581836730
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
> @@ -62,7 +62,7 @@ buildPythonPackage rec {
>              elif name == 'freetype':
>                  path = '${freetype}/lib/libfreetype${ext}'
>              elif name[0:2] == 'av' or name[0:2] == 'sw':
> -                path = '${ffmpeg-full}/lib/lib' + name + '${ext}'
> +                path = '${ffmpeg-full.lib}/lib/lib' + name + '${ext}'

```suggestion
                path = '${lib.getLib ffmpeg-full}/lib/lib' + name + '${ext}'
```
