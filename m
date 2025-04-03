From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfprint-2-tod1-vfs0090
Date: Thu, 03 Apr 2025 19:38:55 +0000
Message-ID: <390101.c2776753932@nixpkgs.nixlore.dev>
In-Reply-To: <390101@nixpkgs.nixlore.dev>
References: <390101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390101#issuecomment-2776753932
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you happen to know why my overlay isn't working? I've been trying to implement the fingerprint feature on my laptop but while trying to switch to this new configuration even with the overlay, it keeps trying to build libfprint-2-tod1-vfs0090-0.8.5. Not entirely sure why
>
> https://github.com/viktor-grunwaldt/t480-fingerprint-nixos/tree/main

This tiny overlay was only working before the merge of #388905. Now you need also to pin `libfprint-tod` to version `1.90.7+git20210222+tod1` as shown in the overlay I linked to in my last comment.

Edit: why not just add this overly here as well:
```nix
final: prev: {
  libfprint-2-tod1-vfs0090 =
    (prev.libfprint-2-tod1-vfs0090.override {
      libfprint-tod = prev.libfprint-tod.overrideAttrs (old: rec {
        version = "1.90.7+git20210222+tod1";
        src = old.src.overrideAttrs {
          rev = "v${version}";
          outputHash = "0cj7iy5799pchyzqqncpkhibkq012g3bdpn18pfb19nm43svhn4j";
          outputHashAlgo = "sha256";
        };
        buildInputs = (old.buildInputs or [ ]) ++ [ final.nss ];
        mesonFlags = [
          "-Ddrivers=all"
          "-Dudev_hwdb_dir=${placeholder "out"}/lib/udev/hwdb.d"
        ];
      });
    }).overrideAttrs
      { meta.broken = false; };
};
```
