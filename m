From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] albert: 0.23.0 -> 0.24.1
Date: Fri, 05 Jul 2024 12:55:28 +0000
Message-ID: <323342.c2210830186@nixpkgs.nixlore.dev>
In-Reply-To: <323342@nixpkgs.nixlore.dev>
References: <323342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323342#issuecomment-2210830186
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still needs to be merged before you can use it in 24.05, but in the meantime you can use an [overlay](https://wiki.nixos.org/wiki/Overlays) in your `configuration.nix` to apply these changes yourself:
```nix
{ pkgs, ...}:
{
  nixpkgs.overlays = [
    (final: prev: {
      albert = prev.albert.overrideAttrs rec {
        version = "0.24.2";
        src = prev.fetchFromGitHub {
          owner = "albertlauncher";
          repo = "albert";
          rev = "v${version}";
          sha256 = "sha256-Z88amcPb2jCJduRu8CGQ20y2o5cXmL4rpRL0hGCEYgM=";
          fetchSubmodules = true;
        };
        postPatch = ''
          find -type f -name CMakeLists.txt -exec sed -i {} -e '/INSTALL_RPATH/d' \;

          sed -i src/app/qtpluginprovider.cpp \
            -e "/QStringList install_paths;/a    install_paths << QFileInfo(\"$out/lib\").canonicalFilePath();"
        '';
      };
    })
  ];
}
```
As you can see from the overlay, a newer version of albert `0.24.2` was merged in https://github.com/NixOS/nixpkgs/pull/324245, but I don't know if this PR should get merged first and then we make another backport for the newer version or if we can modify this to merge `0.24.2` instead of `0.24.1`.
