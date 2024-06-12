From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple libXNVCtrl in system after update
Date: Wed, 12 Jun 2024 19:00:39 +0000
Message-ID: <319167.c2163712287@nixpkgs.nixlore.dev>
In-Reply-To: <319167@nixpkgs.nixlore.dev>
References: <319167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319167#issuecomment-2163712287
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @VeilSilence thanks for noticing!
>
> The impure deployment of the library via `hardware.opengl.extraPackages` was a compromise, and so, to an extent, is the new approach. Multiple versions of the library sneaking into the closure is a possible side-effect, maybe we could polish this further. Could you post the outputs of `nix why-depends /run/current-system /nix/store/.../libXNVCTRL-...so` for each version of the library? You can also use `nixpkgs#nix-tree` for the purpose
```shell
nix why-depends /run/current-system /nix/store/.../libXNVCTRL-...so
error: getting status of '/nix/store/.../libXNVCTRL-...so': No such file or directory

❯  nix why-depends /run/current-system /nix/store/.../libXNVCtrl-...so
error: getting status of '/nix/store/.../libXNVCtrl-...so': No such file or directory
```
find /nix/store -name 'libXNVCtrl*'
```shell
❯  find /nix/store -name 'libXNVCtrl*'
/nix/store/xmr8a99y0a7xfjiaxghbhi47d7b1khdh-libXNVCtrl-390.157/lib/libXNVCtrl.a
/nix/store/xmr8a99y0a7xfjiaxghbhi47d7b1khdh-libXNVCtrl-390.157/lib/libXNVCtrl.so.0.0.0
/nix/store/xmr8a99y0a7xfjiaxghbhi47d7b1khdh-libXNVCtrl-390.157/lib/libXNVCtrl.so
/nix/store/xmr8a99y0a7xfjiaxghbhi47d7b1khdh-libXNVCtrl-390.157/lib/libXNVCtrl.so.0
/nix/store/cp6gmfn98pbl1xj4sfwrvild9wav8v1q-libXNVCtrl-550.90.07/lib/libXNVCtrl.a
/nix/store/cp6gmfn98pbl1xj4sfwrvild9wav8v1q-libXNVCtrl-550.90.07/lib/libXNVCtrl.so
/nix/store/cp6gmfn98pbl1xj4sfwrvild9wav8v1q-libXNVCtrl-550.90.07/lib/libXNVCtrl.so.0
/nix/store/cp6gmfn98pbl1xj4sfwrvild9wav8v1q-libXNVCtrl-550.90.07/lib/libXNVCtrl.so.0.0.0
/nix/store/zibhj33r9s7b04gjjkfxx05md0rfjmlj-source/src/libXNVCtrl
/nix/store/zibhj33r9s7b04gjjkfxx05md0rfjmlj-source/src/libXNVCtrlAttributes
/nix/store/223k1ryry4m6a47nhq6bgjqyxs1wc32m-libXNVCtrl-555.42.02/lib/libXNVCtrl.a
/nix/store/223k1ryry4m6a47nhq6bgjqyxs1wc32m-libXNVCtrl-555.42.02/lib/libXNVCtrl.so
/nix/store/223k1ryry4m6a47nhq6bgjqyxs1wc32m-libXNVCtrl-555.42.02/lib/libXNVCtrl.so.0
/nix/store/223k1ryry4m6a47nhq6bgjqyxs1wc32m-libXNVCtrl-555.42.02/lib/libXNVCtrl.so.0.0.0
/nix/store/0jzfva7wwmzfgzya3a1wfkbjf3y16xb6-source/src/libXNVCtrl
/nix/store/0jzfva7wwmzfgzya3a1wfkbjf3y16xb6-source/src/libXNVCtrlAttributes
/nix/store/48ky96zh3137j5062gy71xhplr8g9f8d-opengl-drivers/lib/libXNVCtrl.a
/nix/store/48ky96zh3137j5062gy71xhplr8g9f8d-opengl-drivers/lib/libXNVCtrl.so
/nix/store/48ky96zh3137j5062gy71xhplr8g9f8d-opengl-drivers/lib/libXNVCtrl.so.0
/nix/store/48ky96zh3137j5062gy71xhplr8g9f8d-opengl-drivers/lib/libXNVCtrl.so.0.0.0
/nix/store/67nlnnmh10h3ls404021rfdlrf41by6n-steam-run-usr-target/lib/libXNVCtrl.a
/nix/store/67nlnnmh10h3ls404021rfdlrf41by6n-steam-run-usr-target/lib/libXNVCtrl.so
/nix/store/67nlnnmh10h3ls404021rfdlrf41by6n-steam-run-usr-target/lib/libXNVCtrl.so.0
/nix/store/67nlnnmh10h3ls404021rfdlrf41by6n-steam-run-usr-target/lib/libXNVCtrl.so.0.0.0
/nix/store/2k8khh265gmj84g6slbr6zfq9p03q1dp-steam-usr-target/lib/libXNVCtrl.a
/nix/store/2k8khh265gmj84g6slbr6zfq9p03q1dp-steam-usr-target/lib/libXNVCtrl.so
/nix/store/2k8khh265gmj84g6slbr6zfq9p03q1dp-steam-usr-target/lib/libXNVCtrl.so.0
/nix/store/2k8khh265gmj84g6slbr6zfq9p03q1dp-steam-usr-target/lib/libXNVCtrl.so.0.0.0
/nix/store/3nidy6sd5migll8llpdl2512yqr66008-steam-run-fhs/usr/lib64/libXNVCtrl.a
/nix/store/3nidy6sd5migll8llpdl2512yqr66008-steam-run-fhs/usr/lib64/libXNVCtrl.so
/nix/store/3nidy6sd5migll8llpdl2512yqr66008-steam-run-fhs/usr/lib64/libXNVCtrl.so.0
/nix/store/3nidy6sd5migll8llpdl2512yqr66008-steam-run-fhs/usr/lib64/libXNVCtrl.so.0.0.0
/nix/store/nwj2vlj8b0fp31a7fxns7658p2ilbb9x-steam-fhs/usr/lib64/libXNVCtrl.a
/nix/store/nwj2vlj8b0fp31a7fxns7658p2ilbb9x-steam-fhs/usr/lib64/libXNVCtrl.so
/nix/store/nwj2vlj8b0fp31a7fxns7658p2ilbb9x-steam-fhs/usr/lib64/libXNVCtrl.so.0
/nix/store/nwj2vlj8b0fp31a7fxns7658p2ilbb9x-steam-fhs/usr/lib64/libXNVCtrl.so.0.0.0
```
nix why-depends again
```shell
  ~
❯  nix why-depends /run/current-system /nix/store/xmr8a99y0a7xfjiaxghbhi47d7b1khdh-libXNVCtrl-390.157/lib/libXNVCtrl.a
/nix/store/rw780dk85jg0982aq9ad2pqsr62yszqd-nixos-system-Nix-graphical-workstation-24.11.20240609.c7b821b
└───/nix/store/j8djnra1xpyx55gz2nky6gazxgvp3y40-etc
    └───/nix/store/igqxc6nycap61frm1271g25zppsk5sb9-user-environment
        └───/nix/store/nw2fgk3d2040yrmh17ya9lyg34306aiv-home-manager-path
            └───/nix/store/r6sihahiahkdwd1pf6ry47yxk34rg59k-mangohud-0.7.2
                └───/nix/store/b5i61k79ardwi0mahgr9s2bnajmxbylx-mangohud-0.7.2
                    └───/nix/store/xmr8a99y0a7xfjiaxghbhi47d7b1khdh-libXNVCtrl-390.157

  ~
❯  nix why-depends /run/current-system /nix/store/cp6gmfn98pbl1xj4sfwrvild9wav8v1q-libXNVCtrl-550.90.07/lib/libXNVCtrl.a
/nix/store/rw780dk85jg0982aq9ad2pqsr62yszqd-nixos-system-Nix-graphical-workstation-24.11.20240609.c7b821b
└───/nix/store/j8djnra1xpyx55gz2nky6gazxgvp3y40-etc
    └───/nix/store/igqxc6nycap61frm1271g25zppsk5sb9-user-environment
        └───/nix/store/nw2fgk3d2040yrmh17ya9lyg34306aiv-home-manager-path
            └───/nix/store/r6sihahiahkdwd1pf6ry47yxk34rg59k-mangohud-0.7.2
                └───/nix/store/cp6gmfn98pbl1xj4sfwrvild9wav8v1q-libXNVCtrl-550.90.07

  ~
❯  nix why-depends /run/current-system /nix/store/223k1ryry4m6a47nhq6bgjqyxs1wc32m-libXNVCtrl-555.42.02/lib/libXNVCtrl.a
'/nix/store/rw780dk85jg0982aq9ad2pqsr62yszqd-nixos-system-Nix-graphical-workstation-24.11.20240609.c7b821b' does not depend on '/nix/store/223k1ryry4m6a47nhq6bgjqyxs1wc32m-libXNVCtrl-555.42.02'
```
Mangohud for some reason pull two times `libXNVCtrl`? Even though my nvidia driver is 555.52.04 currently.
