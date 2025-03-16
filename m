From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-tod: 1.90.7+git20210222+tod1 -> 1.94.9+tod1
Date: Sun, 16 Mar 2025 06:28:53 +0000
Message-ID: <388905.c2727222390@nixpkgs.nixlore.dev>
In-Reply-To: <388905@nixpkgs.nixlore.dev>
References: <388905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388905#issuecomment-2727222390
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an overlay for users of `libfprint-2-tod1-vfs0090` once this PR takes effect.

overlay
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
