From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: siyuan
Date: Sat, 04 May 2024 19:01:34 +0000
Message-ID: <305131.c2094348189@nixpkgs.nixlore.dev>
In-Reply-To: <305131@nixpkgs.nixlore.dev>
References: <305131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305131#issuecomment-2094348189
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried wraping the appimage. It launches the first time and works properly. but on the second launch it give a couple of errors. `Failed to get kernel serve port` and `Successfully avoid potential data corruption`.
I think it's the same issue that @TomaSajt mentioned. Running `chmod -R +w workspace` makes it work properly.



```
{
  lib,
  fetchurl,
  appimageTools
}:
appimageTools.wrapType2 rec {
  name = "siyuan";
  version = "3.0.12";
  src = fetchurl {
    url = "https://github.com/siyuan-note/siyuan/releases/download/v${version}/siyuan-${version}-linux.AppImage";
    hash = "sha256-grGEYRUplX4rFI3n1ARj3kvHCmYCb3pAWQYKfgGK60E=";
  };
}
```
