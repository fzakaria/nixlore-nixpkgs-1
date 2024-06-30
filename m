From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Sun, 30 Jun 2024 11:40:41 +0000
Message-ID: <315409.c2198532825@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2198532825
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g. I can see with strace that it's not looking in the folder where libpipewire is for dlopen: 

```

openat(AT_FDCWD, "/nix/store/971g0fka30djkcww2ddpx7q66dr86c1q-zlib-1.3.1/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/kq90rz7favab185f9lyabzxc6z0z95w8-libxkbcommon-1.7.0/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/a5vcvrkh1c2ng5kr584g3zw3991vnhks-libGL-1.7.0/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/vzhlcx5vzicjkbb9i37ryslaa6s3gb57-qtbase-6.7.1/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/3nmv7j8h47vlv13y34fnjl6j8rv323yz-qtshadertools-6.7.1/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rqc91nln73pkmp4n6awx5pfhvv2kmla1-qtdeclarative-6.7.1/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fj85yvx8zmakhf63xj0jkrnsih057514-ffmpeg-6.1.1-lib/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pm7q9g2zxqk0n4xln21j0nbii1h2a7qj-fftw-double-3.3.10/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0dbmgkb5pmsm178dfbyvgrdmirinib9p-fmt-10.2.1/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bmx3p14nsy6y048aswkhraxpmdyc417v-gnutls-3.8.5/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/xj1l9pfz750f20z5gjpfamfvyaynn1zw-libsamplerate-0.2.2/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/yi30pd131302wivzrsywjr5sbydi4x1x-lilv-0.24.24/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pfk8sbi90kwylvmvqy9y0z52kj8sg6ky-portaudio-190700_20210406/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jcblgwdjzd3r4z46yy6njzb6mhr6a65y-qtserialport-6.7.1/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cf5k2zfy4vsjg7bgwvmm5bx34vmi0jig-qtscxml-6.7.1/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nbgb7ycijaajlmyvy6767y368zwjz1zf-qtsvg-6.7.1/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/psfcn5h41a4h3cj5kmq1fpfvmkp6fa2z-qtwebsockets-6.7.1/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jx0491wq2p5rlxapjg1w4wdrwgmfiymp-re2-2024-05-01/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qdb8j7p8slyxkqnm1wz4j1iyy68gvv52-SDL2-2.30.3/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1hclbi4yhf7yx6hdfikq01rnxfwzvsjg-spdlog-1.13.0/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/h3kk9izdaxy9xaxkasvkvvjhp3mws1ra-suil-0.10.6/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/bn7pnigb0f8874m6riiw6dngsmdyic1g-gcc-13.3.0-lib/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5k2fkrnnp9w7kjvf7s0ancb5rlnml100-xgcc-13.3.0-libgcc/lib/libpipewire-0.3.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
futex(0x7ad5a033e070, FUTEX_WAKE_PRIVATE, 2147483647) = 0
```

on my machine it seems to be in 
```
/nix/store/crs0mhrx12zlwwcdijqw3ij9scl55hfr-pipewire-1.0.7/lib/libpipewire-0.3.so.0
```
