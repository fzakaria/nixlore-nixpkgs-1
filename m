From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.1.3 -> 8.2.0
Date: Tue, 21 Nov 2023 16:45:13 +0000
Message-ID: <267666.c1821285801@nixpkgs.nixlore.dev>
In-Reply-To: <267666@nixpkgs.nixlore.dev>
References: <267666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267666#issuecomment-1821285801
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to get this working on m2 darwin at the moment:

```
nixpkgs-review pr 267666 --build-args="--fallback"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/267666/head:refs/nixpkgs-review/1
$ git worktree add /Users/wcohen/.cache/nixpkgs-review/pr-267666-3/nixpkgs 9cc3b66a15941549ba883e7d85b678c6a7f9f8ae
Preparing worktree (detached HEAD 9cc3b66a1594)
Updating files: 100% (38113/38113), done.
HEAD is now at 9cc3b66a1594 Merge pull request #268843 from xrelkd/update/joshuto
$ git merge --no-commit --no-ff 1da792d98a800c15034c245694470b737bafc41c
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/Users/wcohen/.cache/nixpkgs-review/pr-267666-3/nixpkgs nixpkgs-overlays=/var/folders/pg/wl09ypf93rq84r1gc2g8ytsw0000gn/T/tmpw8piaiaf --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation -f /Users/wcohen/.cache/nixpkgs-review/pr-267666-3/build.nix --fallback
error: a 'x86_64-linux' with features {} is required to build '/nix/store/mxv9g00nyhn76f2zazv3hvg2z8wbqz0l-mounts.sh.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/267666

21 packages marked as broken and skipped:
alpine-make-vm-image cloud-init cloud-init.dist collectd diffoscope diffoscope.dist diffoscope.man librenms perl536Packages.SysVirt perl536Packages.SysVirt.devdoc perl538Packages.SysVirt perl538Packages.SysVirt.devdoc qemu_full qemu_xen qemu_xen-light qemu_xen_4_15 qemu_xen_4_15-light rubyPackages_2_7.ruby-libvirt rubyPackages_3_0.ruby-libvirt virt-manager-qt zpool-auto-expand-partitions

35 packages failed to build:
appvm cloud-utils cloud-utils.guest colima cot cot.dist darwin.linux-builder darwin.linux-builder-x86_64 docker-machine-kvm libvirt libvirt-glib libvirt-glib.dev libvirt-glib.devdoc lima lima-bin mgmt nixops_unstable nixops_unstable.dist out-of-tree python310Packages.cot python310Packages.cot.dist python310Packages.libvirt python310Packages.libvirt.dist python311Packages.libvirt python311Packages.libvirt.dist qemu qemu-utils qemu_kvm qemu_test rubyPackages.ruby-libvirt rubyPackages_3_2.ruby-libvirt rubyPackages_3_3.ruby-libvirt virt-manager virt-manager.dist virt-viewer

error: build log of '/nix/store/19dlg4034dw69qbpgiq9kw5i8m2ffr00-appvm-unstable-2021-12-20.drv^*' is not available
error: build log of '/nix/store/035b8wg698w66pfjy2rkcfmfnpd7c9nc-appvm-unstable-2021-12-20' is not available
error: build log of '/nix/store/9svni9xpf5gsj443xx2fhfqzr8h38q00-cloud-utils-0.32.drv^*' is not available
error: build log of '/nix/store/6vxghfznrga3xh0jklzxsy16n3l93pqd-cloud-utils-0.32' is not available
error: build log of '/nix/store/9svni9xpf5gsj443xx2fhfqzr8h38q00-cloud-utils-0.32.drv^*' is not available
error: build log of '/nix/store/b323zxamr5lg4np18ss1glpy5l6p8p1b-cloud-utils-0.32-guest' is not available
error: build log of '/nix/store/ah9z0lnkhdwwcv3yqbam5zz0kzf1f5lx-colima-0.5.6.drv^*' is not available
error: build log of '/nix/store/pppszx8z9wbdwdrqbk112jxnkrlnwizc-colima-0.5.6' is not available
error: build log of '/nix/store/vgf3mav2bdyxa1b15v3c2fhfxnd9bsnz-python3.11-cot-2.2.1.drv^*' is not available
error: build log of '/nix/store/3hk2jsv3mh7inmwy9qxaqjf039lr72v5-python3.11-cot-2.2.1' is not available
error: build log of '/nix/store/vgf3mav2bdyxa1b15v3c2fhfxnd9bsnz-python3.11-cot-2.2.1.drv^*' is not available
error: build log of '/nix/store/fczvj2z092r087ml2jkz1n1qpkga102x-python3.11-cot-2.2.1-dist' is not available
error: build log of '/nix/store/2qncxbbhjlcrcdmh6y5lwah5ay7vc0s4-create-builder.drv^*' is not available
error: build log of '/nix/store/zf726anqvknxb1s0ilhrgah84qrpc9dz-create-builder' is not available
error: build log of '/nix/store/wpy9ikm8iamkvlhxq4rd0prwysx1zx3y-create-builder.drv^*' is not available
error: build log of '/nix/store/a5zm5s5dyd1aq57f0hlm50wdrwaqy3qv-create-builder' is not available
error: build log of '/nix/store/yimsq3hyf2bvrfa6bgkpd9m4fgxgax7i-docker-machine-kvm-0.10.0.drv^*' is not available
error: build log of '/nix/store/sh6kmm8zbm4ag92qzh89iy5y0byh1z8i-docker-machine-kvm-0.10.0' is not available
error: build log of '/nix/store/lyp9z7a2v8zsnl22mwli898jakwsdrxd-libvirt-9.9.0.drv^*' is not available
error: build log of '/nix/store/lfh5rlzcsbnfwpw4fwvnx4pkhl05cbiy-libvirt-9.9.0' is not available
error: build log of '/nix/store/7rpyklw6pv0cqipamzb2gmd63l16447d-libvirt-glib-4.0.0.drv^*' is not available
error: build log of '/nix/store/vgy0k2c57bglp6n9p1fzg0iscgl73371-libvirt-glib-4.0.0' is not available
error: build log of '/nix/store/7rpyklw6pv0cqipamzb2gmd63l16447d-libvirt-glib-4.0.0.drv^*' is not available
error: build log of '/nix/store/x380rp73yp6vw7ifbwcc8cmfj6jgj28l-libvirt-glib-4.0.0-dev' is not available
error: build log of '/nix/store/7rpyklw6pv0cqipamzb2gmd63l16447d-libvirt-glib-4.0.0.drv^*' is not available
error: build log of '/nix/store/pnp9mzlb6xvqpnhb8w96cag12vsxy6v8-libvirt-glib-4.0.0-devdoc' is not available
error: build log of '/nix/store/hgc8vjgd4jpw6ghwlxypixpdi663b07k-lima-0.18.0.drv^*' is not available
error: build log of '/nix/store/az16r43g90k7p52w2ymw9nz31yq5gfma-lima-0.18.0' is not available
error: build log of '/nix/store/hch49q9x3f5by0h76akv2awpqxhqk946-lima-0.17.2.drv^*' is not available
error: build log of '/nix/store/v2a1vci6hq0nc246gcph6crsy67zc556-lima-0.17.2' is not available
error: build log of '/nix/store/sx695fgqavns1pgw3ix6l7d4jh2bf54k-mgmt-unstable-2022-10-24.drv^*' is not available
error: build log of '/nix/store/skqqzj7n2aw1ksh7rhd868bw3gbm0nag-mgmt-unstable-2022-10-24' is not available
error: build log of '/nix/store/ph1scfc6562l2vsh2lavmjm83nlyix7k-nixops-unstable-2023-10-26.drv^*' is not available
error: build log of '/nix/store/51iwx9875x2x1ji3hnlcf0mcxbdp8qs8-nixops-unstable-2023-10-26' is not available
error: build log of '/nix/store/ph1scfc6562l2vsh2lavmjm83nlyix7k-nixops-unstable-2023-10-26.drv^*' is not available
error: build log of '/nix/store/vxzfma1xqvkbh354ny5yf02x4l9scqah-nixops-unstable-2023-10-26-dist' is not available
error: build log of '/nix/store/53f02kcq5pnjfa1ysf55dhfqhcz09s0l-out-of-tree-2.1.1.drv^*' is not available
error: build log of '/nix/store/8ddzhrzv59h5afk54x3kv3ridid9hw8d-out-of-tree-2.1.1' is not available
error: build log of '/nix/store/mzljgih8mmdgizqlya6gfr9indxgjidp-python3.10-cot-2.2.1.drv^*' is not available
error: build log of '/nix/store/zq0jkabgh59s073yapbk23qah083b45p-python3.10-cot-2.2.1' is not available
error: build log of '/nix/store/mzljgih8mmdgizqlya6gfr9indxgjidp-python3.10-cot-2.2.1.drv^*' is not available
error: build log of '/nix/store/1llpw2dxrrqfnbw17s10l42i2nly5hj8-python3.10-cot-2.2.1-dist' is not available
error: build log of '/nix/store/3pgwqcxxgnmw5hcyqwlr0m3n9ry2wid3-python3.10-libvirt-9.9.0.drv^*' is not available
error: build log of '/nix/store/n1f5z9wdks6cc1b3f6ymfjw8hxvxpsvy-python3.10-libvirt-9.9.0' is not available
error: build log of '/nix/store/3pgwqcxxgnmw5hcyqwlr0m3n9ry2wid3-python3.10-libvirt-9.9.0.drv^*' is not available
error: build log of '/nix/store/3a32hjj7byifr3y103djsrzvawmq82h4-python3.10-libvirt-9.9.0-dist' is not available
error: build log of '/nix/store/h49wjq3b7chn19vxafsikh2np5pkm0fx-python3.11-libvirt-9.9.0.drv^*' is not available
error: build log of '/nix/store/090irqfsdi1c1l3mrmg07lyx7knwfknn-python3.11-libvirt-9.9.0' is not available
error: build log of '/nix/store/h49wjq3b7chn19vxafsikh2np5pkm0fx-python3.11-libvirt-9.9.0.drv^*' is not available
error: build log of '/nix/store/0mddkb8wp7p12gciwnd0i481k0q222zg-python3.11-libvirt-9.9.0-dist' is not available
error: build log of '/nix/store/y3xqbx7yrp9ay5dbb6ypvzid5jza1whw-qemu-8.2.0-rc0.drv^*' is not available
error: build log of '/nix/store/72mdy8pffvk99g6nc8lr74fgd37rvkdd-qemu-8.2.0-rc0' is not available
error: build log of '/nix/store/l81rrr66znc5axyqa9dc096vdq1jx8vy-qemu-utils-8.2.0-rc0.drv^*' is not available
error: build log of '/nix/store/rq51400m1z6d9iyia022knwryhlby42y-qemu-utils-8.2.0-rc0' is not available
error: build log of '/nix/store/jzxpcj72yvjc74idf91cyqxiw5pfl2gj-qemu-host-cpu-only-8.2.0-rc0.drv^*' is not available
error: build log of '/nix/store/x35h3chcx5glxfw9q027qpicssmshmic-qemu-host-cpu-only-8.2.0-rc0' is not available
error: build log of '/nix/store/4yjf1f50klyjjbas75rja3rjv5cbg2mv-qemu-host-cpu-only-for-vm-tests-8.2.0-rc0.drv^*' is not available
error: build log of '/nix/store/16cnam7i9yclckqq405fiz02cfnq3s6h-qemu-host-cpu-only-for-vm-tests-8.2.0-rc0' is not available
error: build log of '/nix/store/rk9dbz9f74f1ksv49d96ssqpixa32106-ruby3.1.4-ruby-libvirt-0.8.0.drv^*' is not available
error: build log of '/nix/store/8ia8qcm2xddnsfkkz3f4bglncc211y1v-ruby3.1.4-ruby-libvirt-0.8.0' is not available
error: build log of '/nix/store/mmly7yq1azv1azx9c4yc7v2d5a75af9p-ruby3.2.2-ruby-libvirt-0.8.0.drv^*' is not available
error: build log of '/nix/store/chnis5fr9f6kd9ax1z68z4v979235i9y-ruby3.2.2-ruby-libvirt-0.8.0' is not available
error: build log of '/nix/store/isgwbc1d82npvibr0300yd9fw2bcsi2r-ruby3.3.0-preview3-ruby-libvirt-0.8.0.drv^*' is not available
error: build log of '/nix/store/0znirf6cxqhrshy4y7q49vyk5rfmxf2p-ruby3.3.0-preview3-ruby-libvirt-0.8.0' is not available
error: build log of '/nix/store/jfi0swhks1pz6n5y6278y0v472lb4cnn-virt-manager-4.1.0.drv^*' is not available
error: build log of '/nix/store/3axqk3lifjdfagdy3nzv3wsmsyjxd8jr-virt-manager-4.1.0' is not available
error: build log of '/nix/store/jfi0swhks1pz6n5y6278y0v472lb4cnn-virt-manager-4.1.0.drv^*' is not available
error: build log of '/nix/store/0yf3bi39q69lcz62bbhf88h7c5ril888-virt-manager-4.1.0-dist' is not available
error: build log of '/nix/store/dnr4bg5khx61r0w8y7qy9mxxzsypf9nm-virt-viewer-11.0.drv^*' is not available
error: build log of '/nix/store/sxkyf0y7y6fq9398kqlfndfa9b3xy7gq-virt-viewer-11.0' is not available
```
