From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: fix test failures due to env vars
Date: Sat, 12 Oct 2024 10:09:58 +0000
Message-ID: <348031.c2408508050@nixpkgs.nixlore.dev>
In-Reply-To: <348031@nixpkgs.nixlore.dev>
References: <348031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348031#issuecomment-2408508050
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't expect this to be a mass rebuild :skull: I will wait for ofborg to finish first and retarget `staging`... For now I will mark this PR as draft just to be safe.

**Update:** the mass rebuild is most probably due to `mesa`:

```console
$ nix why-depends --precise --derivation nixpkgs#mesa nixpkgs#rust-cbindgen 
/nix/store/9wdy52gv1y9nvc4zyjl8nnziallqvz7a-mesa-24.2.2.drv
└───/: ….9.3.drv",["out"]),("/nix/store/r0dzbar9b3q3pq72ywffq4w50q8zsxww-rust-cbindgen-0.27.0.drv",["out…
    → /nix/store/r0dzbar9b3q3pq72ywffq4w50q8zsxww-rust-cbindgen-0.27.0.drv

$ nix derivation show nixpkgs#mesa | grep rust-cbindgen
      "nativeBuildInputs": "/nix/store/idhgl5z435l1hid29af4hkp8v952w8v3-meson-1.5.1 /nix/store/02vzklfgfpaf457rq927fq3jj5hn133f-pkg-config-wrapper-0.29.2 /nix/store/m0g218hn4rbq2wj7szzg8a112alq1qvc-ninja-1.12.1 /nix/store/snk7p4lim2snqiy9339ghij0km41n46k-intltool-0.51.0 /nix/store/za1x44ayl8x3dga0ampj1prqsdnq2yxd-bison-3.8.2 /nix/store/9z7zqgsw0lcn79rdvmak680sjzi5pyzf-flex-2.6.4 /nix/store/xvsyiva0lnb60m6hihazkc11gdjgfy8i-file-5.45-dev /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5 /nix/store/zxl97260xfw4pd13jrnkaghkalbin3y5-python3.12-packaging-24.1 /nix/store/f4kd84nwjrac6sbkgb3w8q2jmfdnq9vn-python3.12-pycparser-2.22 /nix/store/77nakwgzax6xlj20zxx7i41lldlzkfsg-python3.12-mako-1.3.5 /nix/store/wxf86z24p2pk1vzrsj3051nal0d3mhf9-python3.12-ply-3.11 /nix/store/84b7b30qi2v9x63pqda03z0z1yfdgq0p-python3.12-pyyaml-6.0.2 /nix/store/rxj2fhgd3rh9fxcmwncvdza3sfylmgw1-jdupes-1.28.0 /nix/store/5q83mzmq7ifjahdf7wc8d51xggfcmsx4-glslang-14.3.0-bin /nix/store/n4nnqpcaxk621i8lwr86116fv5kfy3jl-rustc-wrapper-1.80.1 /nix/store/g637s3hvjgvm4xnypqg0ynr7xwxp1r62-rust-bindgen-0.69.4 /nix/store/sssc67hl67w7vhfx0l383b81vv58mk7b-rust-cbindgen-0.27.0 /nix/store/fhq35yg47i18i1zz8j7az904823r6cxr-rust-bindgen-hook /nix/store/0m1ggm1y9dj8r9cp4jd52k0k96rfinfp-wayland-scanner-1.23.1-dev /nix/store/xicrk4waf3kazyf96aaavsirgx241r0s-separate-debug-info.sh",
      "/nix/store/r0dzbar9b3q3pq72ywffq4w50q8zsxww-rust-cbindgen-0.27.0.drv": {
```

ofborg reports:
- https://gist.github.com/GrahamcOfBorg/2a5804c26d946f75963843686c31fb16
- https://github.com/NixOS/nixpkgs/pull/348031/checks?check_run_id=31444019047
- https://github.com/NixOS/nixpkgs/pull/348031/checks?check_run_id=31444579059
- https://logs.ofborg.org/?key=nixos/nixpkgs.348031&attempt_id=24d3cf63-dd75-4db8-9257-e081c1816fee

**Update:**
- retargeted `staging-next`, waiting for upstream response to stabilize the patch URL & hash.
- upstream has stalled, so vendored the patch in nixpkgs, waiting for ofborg...
