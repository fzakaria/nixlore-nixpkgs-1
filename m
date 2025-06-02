From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-05-30
Date: Mon, 02 Jun 2025 23:13:58 +0000
Message-ID: <412425.c2932829900@nixpkgs.nixlore.dev>
In-Reply-To: <412425@nixpkgs.nixlore.dev>
References: <412425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412425#issuecomment-2932829900
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following PR should unbreak libosinfo in staging-next: https://github.com/NixOS/nixpkgs/pull/413412

Currently affects gnome/nautilus on staging-next

```
error: builder for '/nix/store/348q9hzm3vsgbpgn28whfyhazrbamag7-libosinfo-1.11.0.drv' failed with exit code 1;
       last 25 log lines:
       > ../osinfo/osinfo_loader.c: At top level:
       > ../osinfo/osinfo_loader.c:1905:42: error: expected ';', ',' or ')' before 'ATTRIBUTE_UNUSED'
       >  1905 | catchXMLError(void *ctx, const char *msg ATTRIBUTE_UNUSED, ...)
       >       |                                          ^~~~~~~~~~~~~~~~
       > ../osinfo/osinfo_loader.c: In function 'osinfo_loader_process_xml':
       > ../osinfo/osinfo_loader.c:1948:25: error: 'catchXMLError' undeclared (first use in this function)
       >  1948 |     pctxt->sax->error = catchXMLError;
       >       |                         ^~~~~~~~~~~~~
       > ../osinfo/osinfo_loader.c:1948:25: note: each undeclared identifier is reported only once for each function it appears in
       > [63/111] Compiling C object osinfo/libosinfo-1.0.so.0.1011.0.p/osinfo_image.c.o
       > [64/111] Compiling C object osinfo/libosinfo-1.0.so.0.1011.0.p/osinfo_tree.c.o
       > [65/111] Compiling C object osinfo/libosinfo-1.0.so.0.1011.0.p/osinfo_imagelist.c.o
       > [66/111] Compiling C object tests/test-device.p/test-device.c.o
       > [67/111] Compiling C object tools/osinfo-detect.p/osinfo-detect.c.o
       > [68/111] Compiling C object tools/osinfo-query.p/osinfo-query.c.o
       > [69/111] Compiling C object tools/osinfo-install-script.p/osinfo-install-script.c.o
       > [70/111] Compiling C object osinfo/libosinfo-1.0.so.0.1011.0.p/osinfo_os.c.o
       > [71/111] Compiling C object osinfo/libosinfo-1.0.so.0.1011.0.p/osinfo_media.c.o
       > [72/111] Compiling C object tests/test-devicelinklist.p/test-devicelinklist.c.o
       > [73/111] Compiling C object tests/test-firmware.p/test-firmware.c.o
       > [74/111] Compiling C object tests/test-entity.p/test-entity.c.o
       > [75/111] Compiling C object osinfo/libosinfo-1.0.so.0.1011.0.p/osinfo_db.c.o
       > [76/111] Compiling C object tests/test-filter.p/test-filter.c.o
       > [77/111] Compiling C object tests/test-db.p/test-db.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/348q9hzm3vsgbpgn28whfyhazrbamag7-libosinfo-1.11.0.drv
error: 1 dependencies of derivation '/nix/store/5qby3b1n74nqmhr9vvqwgi78kqz8376d-localsearch-3.9.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dxkr73qa13lfla321sm4g3znl6gdar1n-gnome-control-center-48.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a8nm31q6i504xxc7vjlw5jmsnb1i8gvr-localsearch-3.9.0_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2ndqrcmzaswm3lny1wssa9ygvi6idxs5-nautilus-48.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lr776jazhkdaawqv801xhidg4acyx0zw-system-generators.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m27pcsgzwnshb5fya41g0lpgxg2akmpg-system-shutdown.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kpw7k587jh0w8l8rjjdjs2jajws1wzyv-user-generators.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j87rnz05cn0a81rd6cca3ys7kznxpa9r-file-roller-44.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1mpaylc67pzh0bkcabaqkzqv31d3xn5r-gnome-control-center-48.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hy329x7jm0vmnkhrvzgghx0xwql0wf11-nautilus-48.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kw3wrax211z4xr38x881iwskfyn0dwqp-unit-display-manager.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qri9bzf61bhi8di75kai74sbfis5yyr0-file-roller-44.5_fish-completions.drv' failed to build
error: 4 dependencies of derivation '/nix/store/8via3i853z33y81rj3rrl83j90qaa7w5-man-paths.drv' failed to build
error: 4 dependencies of derivation '/nix/store/gvfimby57m677mzrhkbbl6kb43xhchdq-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y3xhfqg2prvj6rcrswpsfkrmbgfxfi7r-X-Restart-Triggers-polkit.drv' failed to build
error: 3 dependencies of derivation '/nix/store/19q9lsc1f940hdh4y3f17pwgbk957x6c-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6px7l8if1c1ldba60vk17yvkwwah6l35-etc-pam-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fybnqd8x1fprb8ksqinzrlhq06giw03x-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9nkc44693rlgclnfv26h82k6zyf87gxb-set-environment.drv' failed to build
error: 4 dependencies of derivation '/nix/store/hrwbi0hbcs74y0cxz0a0gnnv36bv627p-system_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gn2wwd1gmza0jhjbsmbvhdjdwm517qmz-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g8xbmrs2jg3j3wsjvysblhqv8jmg1imw-X-Restart-Triggers-dbus.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rs53shdkrczal4davyz7f4jyqxil7635-etc-fish-nixos-env-preinit.fish.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vdz9vclfcgmlbq69f6qja8ylw893kmm0-etc-man_db.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/23hj6a6i4xgpn2wrx7jf77kjs0h1j88g-etc-profile.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rizzdzrw8qczlcq34h081kqxlkf9x71h-unit-polkit.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sj7cv7hhrc3smnb0mp0ah4vvg1d0mmcm-abstractions-bash.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5cgvqh6ahv3mp5lcmd1glcspjhpswp6i-unit-dbus.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jrkwszr2ahw0d9x3nnk8vls05lja86dr-unit-dbus.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2mybvynwdrhjv94didl14153yvrjrih0-apparmor.d.drv' failed to build
error: 2 dependencies of derivation '/nix/store/y8s0f63mgc2ix3y5pha1b03p684c3wnv-user-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4y7n9ddvlv119074zsdqb7vk4qg7qrkv-X-Restart-Triggers-apparmor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pnrpy5rd11vahlb1r07wnzzfrkr6gs9w-unit-apparmor.service.drv' failed to build
error: 6 dependencies of derivation '/nix/store/sf9wflwbdib585fclxsydplbgqgw90iy-system-units.drv' failed to build
error: 14 dependencies of derivation '/nix/store/n2l1s7digfacbjn0kak0v6qx65g3ah80-etc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ccr6gx9aa2wivhfdfmjispybir8q02al-nixos-system-fabian-desktop-25.11.20250602.f5096bb.drv' failed to build
```
