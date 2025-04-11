From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Fri, 11 Apr 2025 20:56:27 +0000
Message-ID: <395063.c2797996763@nixpkgs.nixlore.dev>
In-Reply-To: <395063@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#issuecomment-2797996763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really do no know how to move this forward 😓 

but I used this overlay for dino:

```nix
# https://github.com/NixOS/nixpkgs/pull/395063
libnice' = (libnice.override {
  gupnp-igd = (gupnp-igd.override {
    gupnp = gupnp_1_6;
  }).overrideAttrs ({ src, ... }: rec {
    version = "1.6.0";
    src = fetchurl {
      url = "mirror://gnome/sources/gupnp-igd/${lib.versions.majorMinor version}/gupnp-igd-${version}.tar.xz";
      hash = "sha256-QJmXgzmrIhJtSWjyozK20JT8RMeHl4YHgfH8LxF3G3Q=";
    };
  });
}).overrideAttrs ({ postPatch ? "", ... }: {
  postPatch = postPatch + ''
    substituteInPlace meson.build \
      --replace-fail "gupnp-igd-1.0" "gupnp-igd-1.6"
  '';
});
```
