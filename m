From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.libmateweather: build against libsoup_3
Date: Tue, 15 Apr 2025 13:15:21 +0000
Message-ID: <398828.c2805023094@nixpkgs.nixlore.dev>
In-Reply-To: <398828@nixpkgs.nixlore.dev>
References: <398828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398828#issuecomment-2805023094
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/nixpkgs]$ nix why-depends .#nixosTests.mate .#libsoup_2_4 --derivation
/nix/store/59qdfklcf9dbg0m7w7b6iysks08ii4pa-vm-test-run-mate.drv
└───/nix/store/3i4mjpv8y8cqv4bvz96k1580b188lhwy-nixos-test-driver-mate.drv
    └───/nix/store/zh069kixxh1ry8ngsmzdzami9ahd3x1s-nixos-vm.drv
        └───/nix/store/hhqgnazdngszn061kviqncff3ma905bg-nixos-system-machine-test.drv
            └───/nix/store/x483nvdpjz207032kcfa1id1lz8nr70i-system-path.drv
                └───/nix/store/prsrlsrabj1c98jbs9syq41iw8qq4pp6-caja-with-extensions-1.28.0.drv
                    └───/nix/store/b1zxgff21f6n6dbllyf8rbkyd97m08j2-gupnp-1.4.4.drv
                        └───/nix/store/79akb5lpzk29pygi6lrsv2w5vdw0xmcw-libsoup-2.74.3.drv
```
there are still libgdata and gupnp that both depend on libsoup, i'll test whether the nixosTests on mate x11 pass without those
