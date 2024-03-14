From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] MATE 1.28
Date: Thu, 14 Mar 2024 15:20:56 +0000
Message-ID: <289062.c1997707465@nixpkgs.nixlore.dev>
In-Reply-To: <289062@nixpkgs.nixlore.dev>
References: <289062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289062#issuecomment-1997707465
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can avoid the installation of two instances of the `caja` package:

```console
$ ls /nix/store | sort --key=1.33 | grep -i caja-1.28.0$
6z439d6wqbdik3ah0mwjh6lma33fcivl-caja-1.28.0
qvj22g9igr3d1zv7sb3pqdw1qx5833x2-caja-1.28.0
```
```console
$ nix why-depends --all /run/current-system /nix/store/6z439d6wqbdik3ah0mwjh6lma33fcivl-caja-1.28.0
/nix/store/mn5i6zy97bsym9lfvdamlrds906mbi12-nixos-system-romildo-Mate-Nvidia-24.05.git.3de103dc96d2
├───/nix/store/76m0ggiiydwp5h7k2svsa9j0iqx5l3sd-system-path
│   ├───/nix/store/4xvypjw2lg0284whgpw3gsbp6ngzw0dv-caja-extensions-1.28.0
│   │   └───/nix/store/6z439d6wqbdik3ah0mwjh6lma33fcivl-caja-1.28.0
│   ├───/nix/store/bpif8ji8fxh4xjxj0g6fm4gwyg5a2cyn-engrampa-1.28.1
│   │   └───/nix/store/6z439d6wqbdik3ah0mwjh6lma33fcivl-caja-1.28.0
│   ├───/nix/store/p6p8fmdpif4ccff4nyw5mawsrm88xywj-caja-with-extensions-1.28.0
│   │   ├───/nix/store/6z439d6wqbdik3ah0mwjh6lma33fcivl-caja-1.28.0
│   │   └───/nix/store/4xvypjw2lg0284whgpw3gsbp6ngzw0dv-caja-extensions-1.28.0
│   ├───/nix/store/pfqv37i7xnj7qmq2457vx4hsha27hncm-mate-control-center-1.28.0
│   │   └───/nix/store/6z439d6wqbdik3ah0mwjh6lma33fcivl-caja-1.28.0
│   ├───/nix/store/vwi5g0nqvdz9m7xr8s3a5gf8r6bxh1rf-atril-1.28.0
│   │   └───/nix/store/6z439d6wqbdik3ah0mwjh6lma33fcivl-caja-1.28.0
│   └───/nix/store/b6s1gjriy3940427lig3azpg4rg95xzx-mate-settings-daemon-wrapped-1.28.0
│       └───/nix/store/pfqv37i7xnj7qmq2457vx4hsha27hncm-mate-control-center-1.28.0
└───/nix/store/s6znx2ag3fgbr1d7n2wb1921530a5vbp-etc
    ├───/nix/store/76m0ggiiydwp5h7k2svsa9j0iqx5l3sd-system-path
    ├───/nix/store/j7pv9rv35hhl6dk2xl492mikw8wysb88-dbus-1
    │   └───/nix/store/76m0ggiiydwp5h7k2svsa9j0iqx5l3sd-system-path
    ├───/nix/store/3gd8d5qklvy3ls4yb76f5a1cmvnrjc1g-system-units
    │   ├───/nix/store/ka1ymc93d9626qzm28x2vkwfl01wdrz2-unit-polkit.service
    │   │   └───/nix/store/4x8hb29c7b0l56vhrqwhgvxfjd4lc1yn-X-Restart-Triggers-polkit
    │   │       └───/nix/store/76m0ggiiydwp5h7k2svsa9j0iqx5l3sd-system-path
    │   └───/nix/store/1rgwbbr5wwp5jl1gd0rmi2dlk376bgh5-unit-dbus.service
    │       └───/nix/store/jj3gby5arl7m35kdmwvjbz0nnqizdv0z-X-Restart-Triggers-dbus
    │           └───/nix/store/j7pv9rv35hhl6dk2xl492mikw8wysb88-dbus-1
    └───/nix/store/ljmvbr4grv2h3fp5fv25wi83yf3xgwvr-user-units
        └───/nix/store/3j9ywl17dfvv36n6b65j0jh1cl09v0rd-unit-dbus.service
            └───/nix/store/jj3gby5arl7m35kdmwvjbz0nnqizdv0z-X-Restart-Triggers-dbus
```

```console
$ nix why-depends --all /run/current-system /nix/store/qvj22g9igr3d1zv7sb3pqdw1qx5833x2-caja-1.28.0
/nix/store/mn5i6zy97bsym9lfvdamlrds906mbi12-nixos-system-romildo-Mate-Nvidia-24.05.git.3de103dc96d2
├───/nix/store/76m0ggiiydwp5h7k2svsa9j0iqx5l3sd-system-path
│   └───/nix/store/p6p8fmdpif4ccff4nyw5mawsrm88xywj-caja-with-extensions-1.28.0
│       └───/nix/store/qvj22g9igr3d1zv7sb3pqdw1qx5833x2-caja-1.28.0
└───/nix/store/s6znx2ag3fgbr1d7n2wb1921530a5vbp-etc
    ├───/nix/store/76m0ggiiydwp5h7k2svsa9j0iqx5l3sd-system-path
    ├───/nix/store/j7pv9rv35hhl6dk2xl492mikw8wysb88-dbus-1
    │   └───/nix/store/76m0ggiiydwp5h7k2svsa9j0iqx5l3sd-system-path
    ├───/nix/store/3gd8d5qklvy3ls4yb76f5a1cmvnrjc1g-system-units
    │   ├───/nix/store/ka1ymc93d9626qzm28x2vkwfl01wdrz2-unit-polkit.service
    │   │   └───/nix/store/4x8hb29c7b0l56vhrqwhgvxfjd4lc1yn-X-Restart-Triggers-polkit
    │   │       └───/nix/store/76m0ggiiydwp5h7k2svsa9j0iqx5l3sd-system-path
    │   └───/nix/store/1rgwbbr5wwp5jl1gd0rmi2dlk376bgh5-unit-dbus.service
    │       └───/nix/store/jj3gby5arl7m35kdmwvjbz0nnqizdv0z-X-Restart-Triggers-dbus
    │           └───/nix/store/j7pv9rv35hhl6dk2xl492mikw8wysb88-dbus-1
    └───/nix/store/ljmvbr4grv2h3fp5fv25wi83yf3xgwvr-user-units
        └───/nix/store/3j9ywl17dfvv36n6b65j0jh1cl09v0rd-unit-dbus.service
            └───/nix/store/jj3gby5arl7m35kdmwvjbz0nnqizdv0z-X-Restart-Triggers-dbus
```

Similar for `mate-panel`.
