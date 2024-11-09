From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vte-0.78.0 on Darwin
Date: Sat, 09 Nov 2024 01:26:05 +0000
Message-ID: <354092.c2465968332@nixpkgs.nixlore.dev>
In-Reply-To: <354092@nixpkgs.nixlore.dev>
References: <354092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354092#issuecomment-2465968332
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does, I'm using an overlay in the meantime:
```nix
_: _final: prev: {
  # TODO: remove after https://github.com/NixOS/nixpkgs/pull/353204 is available
  vte = prev.vte.overrideAttrs (oldAttrs: rec {
    version = "0.78.1";
    src = prev.fetchFromGitLab {
      domain = "gitlab.gnome.org";
      owner = "GNOME";
      repo = "vte";
      rev = version;
      hash = "sha256-dVCvf4eTIJlrSzG6xLdKU47N9uAtHDwRrGkWtSmqbEU=";
    };
    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ prev.fast-float ];
    patches = oldAttrs.patches or [ ] ++ [
      # build: Add fast_float dependency
      # https://gitlab.gnome.org/GNOME/vte/-/issues/2823
      (prev.fetchpatch {
        name = "0003-build-Add-fast_float-dependency.patch";
        url = "https://gitlab.gnome.org/GNOME/vte/-/commit/f6095fca4d1baf950817e7010e6f1e7c313b9e2e.patch";
        hash = "sha256-EL9PPiI5pDJOXf4Ck4nkRte/jHx/QWbxkjDFRSsp+so=";
      })
      (prev.fetchpatch {
        name = "0003-widget-termprops-Use-fast_float.patch";
        url = "https://gitlab.gnome.org/GNOME/vte/-/commit/6c2761f51a0400772f443f12ea23a75576e195d3.patch";
        hash = "sha256-jjM9bhl8EhtylUIQ2nMSNX3ugnkZQP/2POvSUDW0LM0=";
      })
      (prev.fetchpatch {
        name = "0003-build-Use-correct-path-to-include-fast_float.h.patch";
        url = "https://gitlab.gnome.org/GNOME/vte/-/commit/d09330585e648b5c9991dffab4a06d1f127bf916.patch";
        hash = "sha256-YGVXt2VojljYgTcmahQ2YEZGEysyUSwk+snQfoipJ+E=";
      })
    ];
  });
}
```
