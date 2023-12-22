From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphite-gtk-theme does not create all themes
Date: Fri, 22 Dec 2023 20:50:29 +0000
Message-ID: <276115.c1868060776@nixpkgs.nixlore.dev>
In-Reply-To: <276115@nixpkgs.nixlore.dev>
References: <276115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276115#issuecomment-1868060776
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the documentation, the rimless versions are installed when the install script is given the option `--tweeks rimless`, which has the effect of removing the 2px outline around the windows.

This option does not create themes with different names. The names of the themes are the same, with or without this option. So themes named `Graphite-Rimless` or `Graphite-Rimless-Dark` are never created by the install script.

In order to obtain variations of the basic themes, the package should be overriden. For instance, one can put the following in `environment.systemPackages`:
``` nix
(graphite-gtk-theme.override {
  sizeVariants = [ "compact" ];
  tweaks = [ "nord" "normal" "rimless" ];
  wallpapers = true;
  withGrub = true;
})
```
