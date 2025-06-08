From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildOctavePackage: add passthru tests
Date: Sun, 08 Jun 2025 06:29:22 +0000
Message-ID: <411718.c2953619374@nixpkgs.nixlore.dev>
In-Reply-To: <411718@nixpkgs.nixlore.dev>
References: <411718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411718#issuecomment-2953619374
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the `pkg test` passthru added, I found the following failures:

```
/nix/store/4i39kgpnrh0qb800g3q5ja7w67w8wbxl-octave-10.1.0-ncarray-1.0.6-pkg-test.drv
/nix/store/528a2a5bzvblxqfgv12121wkmha4xkcv-octave-10.1.0-env.drv
/nix/store/6jrxaxgqbf72czv47y2h38fabsdb7f1g-octave-10.1.0-video-2.1.3-pkg-test.drv
/nix/store/872w7p4qpyp88h7bj1nq5560kzy60ckz-octave-10.1.0-interval-3.2.1-pkg-test.drv
/nix/store/9mabfg4lmp60iz584bjgc0igg3n8ngii-octave-10.1.0-image-acquisition-0.3.0-pkg-test.drv
/nix/store/9mdpaqw8i637xwv3p0fq7mcldp71l1pz-octave-10.1.0-geometry-unstable-2021-07-07-pkg-test.drv
/nix/store/f17xjdg2kzq00xz5qvw7faa8xwaic2zw-octave-10.1.0-gsl-2.1.1-pkg-test.drv
/nix/store/gx5kavqxxbikwwry5rfpx2b6g106azn4-octave-10.1.0-msh-1.0.12-pkg-test.drv
/nix/store/hpscc4df3qxi2vf72s4rk5s5zn5gg95x-octave-10.1.0-financial-0.5.3-pkg-test.drv
/nix/store/hr3wyy2q0dgw0p5zndc11188bnvjm9qr-octave-10.1.0-symbolic-3.2.1-pkg-test.drv
/nix/store/hsii3pzkgrd3diy82h8rcmmaiymf7wai-octave-10.1.0-mapping-1.4.2-pkg-test.drv
/nix/store/i3z0b11flk43zygw4dyzj84g5pgqads6-octave-10.1.0-audio-2.0.5-pkg-test.drv
/nix/store/jqifw5fgw8ixrv4phlzmzjydkl32l3rn-octave-10.1.0-arduino-0.10.0-pkg-test.drv
/nix/store/k8i5b5icp301ay2c44jadg086z2nhgjp-octave-10.1.0-database-2.4.4-pkg-test.drv
/nix/store/kfhws65ap29f2g53p369bv33540p5yd6-octave-10.1.0-env.drv
/nix/store/l187whcckkbp51xiqxwxcdj34m3czl7d-octave-10.1.0-env.drv
/nix/store/mgag7d0x6ch0fzrsrr4zrpg8apgvwiiw-octave-10.1.0-stk-2.8.1-pkg-test.drv
/nix/store/na4kxiq1h55ykzpgqggqallrfv48jgw6-octave-10.1.0-env.drv
/nix/store/nzhppa2kdajsdamprq54wjz4nsah6f8j-octave-10.1.0-image-2.16.1-pkg-test.drv
/nix/store/pslhgz1q5q6zx50dka2c8j3w73lxvhlh-octave-10.1.0-control-3.6.1-pkg-test.drv
/nix/store/pvqwm7kl1x5r1a80fa6gwd2chskm0nwh-octave-10.1.0-lssa-0.1.4-pkg-test.drv
/nix/store/vb0rq6karzcdxynh8509nv231wq07npb-octave-10.1.0-signal-1.4.6-pkg-test.drv
/nix/store/vcy3r60z4bzgjl7frxvw9j6v5sxqkbs2-octave-10.1.0-instrument-control-0.9.5-pkg-test.drv
/nix/store/wfag95gzb8z6bp2jrlgh18yzxbq9p0zd-octave-10.1.0-queueing-1.2.7-pkg-test.drv
/nix/store/wk2s6g4903c4q50g91fpj80v68kix2j3-octave-10.1.0-statistics-1.7.0-pkg-test.drv
/nix/store/ydf2mn9a86hsx6zwv9i0gh41gbmyvyj2-octave-10.1.0-nan-3.7.0-pkg-test.drv
/nix/store/ysx5d8w5w8960c3c8krj28pn4i6iawg6-octave-10.1.0-env.drv
```

Not sure exactly what to which package do the `-env` failures belong to... Also, not sure how whether we should mark these packages as broken due to these failures.
