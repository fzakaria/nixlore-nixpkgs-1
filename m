From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-configtool propagates some packages
Date: Fri, 08 Nov 2024 20:16:07 +0000
Message-ID: <354026.c2465678581@nixpkgs.nixlore.dev>
In-Reply-To: <354026@nixpkgs.nixlore.dev>
References: <354026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354026#issuecomment-2465678581
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem with a lot of packages (talking about cups specifically):

```
› nix why-depends .\#nixosConfigurations.hp-laptop.config.system.build.toplevel n\#cups.out --all 
/nix/store/d36yjcvhimwk16iiv99rbxjzfsm9v1bb-nixos-system-hp-laptop-24.11.20241105.4aa3656
├───/nix/store/ic0jcj434wilb2bn9j12nzmngi3cvkph-system-path
│   ├───/nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11
│   ├───/nix/store/qwzscsi3s9qvdhkm1vrwsr9jk3xahdcb-telegram-desktop-5.7.1
│   │   ├───/nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11
│   │   └───/nix/store/wjp3g6rvjz80llsgnampyggxrij32s4p-kcoreaddons-6.7.0
│   │       └───/nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11
│   ├───/nix/store/bb159ix8681aipiqcf2njacf8gkn0hnp-chromium-130.0.6723.91
│   │   ├───/nix/store/6ai2r568mgh6ckv7dnwh0rjj6plag199-chromium-130.0.6723.91
│   │   │   └───/nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11
│   │   └───/nix/store/i08nq7diqm66fmai3xd069cr02w7iqsa-chromium
│   │       └───/nix/store/6ai2r568mgh6ckv7dnwh0rjj6plag199-chromium-130.0.6723.91
│   ├───/nix/store/pgdngdv9g5s2ggday3v6cs3rmw0szpgw-inkscape-1.3.2
│   │   └───/nix/store/00k65b5bmwji0q799jq6nc4drhww1ij2-ghostscript-with-X-10.04.0
│   │       └───/nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11
│   ├───/nix/store/rcn8zfr3a4dvlcpx3nha9w655lmc3v1w-krita-5.2.6
│   │   ├───/nix/store/d4z62aw36hd27aibmll18khkrs0gj02k-kded-5.116.0
│   │   │   └───/nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11
│   │   ├───/nix/store/6pbdsihmmbrzy5rsslkdqjv326zk0h73-krita-unwrapped-5.2.6
│   │   │   ├───/nix/store/d4z62aw36hd27aibmll18khkrs0gj02k-kded-5.116.0
│   │   │   └───/nix/store/mlzv1m48nrwziq7a2lprcjilyxlyksax-kio-5.116.0
│   │   │       └───/nix/store/d4z62aw36hd27aibmll18khkrs0gj02k-kded-5.116.0
│   │   ├───/nix/store/mlzv1m48nrwziq7a2lprcjilyxlyksax-kio-5.116.0
│   │   └───/nix/store/xihx28ca7lcldngbh4vlks5rz60pqz2j-krita-plugin-gmic-3.2.4.1
│   │       └───/nix/store/6pbdsihmmbrzy5rsslkdqjv326zk0h73-krita-unwrapped-5.2.6
│   ├───/nix/store/azqnhf0z40clwwgbhh8w5w9k7k1l0rlf-keepassxc-2.7.9
│   │   └───/nix/store/mlzv1m48nrwziq7a2lprcjilyxlyksax-kio-5.116.0
│   └───/nix/store/bknmmbfb5cbqr5z786k4qnpljp8m1kif-zathura-with-plugins-0.5.8
│       └───/nix/store/m47gvlyxgc5fay0wj66rl74vjayln417-zathura-ps-0.2.8
│           └───/nix/store/srnfqvhc68hyhrmbcxsfj6qrflhlyzic-libspectre-0.2.12
│               └───/nix/store/00k65b5bmwji0q799jq6nc4drhww1ij2-ghostscript-with-X-10.04.0
```

```
› cat /nix/store/qwzscsi3s9qvdhkm1vrwsr9jk3xahdcb-telegram-desktop-5.7.1/nix-support/propagated-user-env-
packages          
/nix/store/ii86djqx6kb39qqhzsbwd5hmqf276xzz-dbus-1.14.10 /nix/store/7bvzsk07az1d9hnpy9d5cpvnizbzmdcd-systemd-256.7 /nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11 %
```

```
› l /nix/var/nix/profiles/system-*-link/sw/bin/cupsd
lrwxrwxrwx 1 root root 65 Jan  1  1970 /nix/var/nix/profiles/system-2195-link/sw/bin/cupsd -> /nix/store/3mfk8bbdm218328q4m8ldfdkir4s6969-cups-2.4.11/bin/cupsd

~
› l /nix/var/nix/profiles/system-*-link
lrwxrwxrwx 1 root root 89 Oct 11 02:40 /nix/var/nix/profiles/system-2194-link -> /nix/store/vnvyi402pw5cl84hjxxfq823gnmvmpvd-nixos-system-hp-laptop-24.11.20241009.5633bcf
lrwxrwxrwx 1 root root 89 Nov  8 20:08 /nix/var/nix/profiles/system-2195-link -> /nix/store/r9s6f42yngqrd2gbpavkywp2iyva1v1m-nixos-system-hp-laptop-24.11.20241105.4aa3656
```

As you can see adding Telegram will install cups globally.
Especially seems weird to see this with the recent vulnerabilities in cups.
Even something as stupid as breeze-icons-6.7.0 will install cups.

Title needs to be adjusted, seems like a major problem.

This is a recent problem:
known good version: 24.11.20241009.5633bcf
known bad version: 24.11.20241105.4aa3656
