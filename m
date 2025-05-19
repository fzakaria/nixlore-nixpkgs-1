From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixosTests.installer.simpleUefiSystemdBoot` fails on darwin
Date: Mon, 19 May 2025 06:44:31 +0000
Message-ID: <408618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408618
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite [succeeding on Hydra](https://hydra.nixos.org/build/298023594), `nixosTests.installer.simpleUefiSystemdBoot` fails on Darwin with a ~~fun~~ error:
```
installer: must succeed: nixos-install < /dev/null >&2
installer # copying channel...
installer # building the configuration in /mnt/etc/nixos/configuration.nix...
installer # these 251 derivations will be built:
installer #   /nix/store/02j4z1sy5r69jf126jgwwr9j9jismm6h-unit-console-getty.service-disabled.drv
installer #   /nix/store/044ja95chcwv428c0qhs2m5arvqq6gr4-unit-local-fs.target.drv
installer #   /nix/store/alpdrdfz303wxkw43338cv61zkvwqn99-builder.pl.drv
installer #   /nix/store/0859f1b2wbd98q1m13mciwjv37kdh3pl-udev-path.drv
installer #   /nix/store/08y6l9chc0az24la93hvmw6vs3vick7y-unit-user-.service.drv
installer #   /nix/store/0b8vw6jjyxk8ag0pz6f6mxjs7h3sakl3-unit-nix-daemon.socket.drv
installer #   /nix/store/0bx7ba6fffhc28wqa2kcwb34aib5rqna-find-libs.drv
installer #   /nix/store/7j8sp4axw2vbh539cf62f13fm358xnww-ipv6-privacy-extensions.rules.drv
installer #   /nix/store/8y63q63z8w6w0i1i6ldyy4x1c236fxcf-ipv6-privacy-extensions.rules.drv
installer #   /nix/store/dpxqd34rli7xqg9kqnvh66wkv42zhmq6-extra-hwdb-file.drv
installer #   /nix/store/id4ykf07gyvjr8ycl5i78rq3phkk8kll-extra-udev-rules.drv
installer #   /nix/store/0gj7575h9j4lp4fi0n1976jawwy24qc0-udev-rules.drv
installer #   /nix/store/0jgkap9acww7yxpnwnxgvkg4qd8zcga3-unit-nixos-fake-graphical-session.target.drv
installer #   /nix/store/sgv986mgrpjp1zf7fzin2d97bv73qddj-unit-script-network-setup-start.drv
installer #   /nix/store/0k6s2zkwyfaqppkgxjim9h9kzs5s8s56-unit-network-setup.service.drv
installer #   /nix/store/12w6rayms2wh61yxgdpgba7qqgmban95-etc-systemd-user-preset-00-nixos.preset.drv
installer #   /nix/store/13pld0q13zy4xpsvfi2khhgrjz7w6rbk-extra-hosts.drv
installer #   /nix/store/gd0j7isg0926h7jf7c276z23fv0nf2kq-die-hook.drv
installer #   /nix/store/ax4zavwja2dx8jwfvn9b3vh9fs5frikp-make-binary-wrapper-hook.drv
installer #   /nix/store/arwr2rs42f9cs4m0i9p1q56c1c83r8p1-perl-5.40.0-env.drv
installer #   /nix/store/qlk751v7inqzlys32cgnd6wq2w2vvcd3-install-shell-files.drv
installer #   /nix/store/5zbvmcpphl4vj7mncnl1sjnics700ggz-nixos-container.drv
installer #   /nix/store/8wvl821nfx1mqk351csm3b4snl0glyc9-nixos-enter.drv
installer #   /nix/store/bvnk18kv77nicj8fapf5nrksb3r896rw-getconf-glibc-2.40-66.drv
installer #   /nix/store/gsfhn70wcyd1msa3q5yiad3vv82a805v-nixos-rebuild.drv
installer #   /nix/store/jxnyfgzzwsnkg1syqxvibf73z601nz6w-nixos-version.drv
installer #   /nix/store/k27bki7qjfq2cybkdpnm963m6cr4mfz3-perl-5.40.0-env.drv
installer #   /nix/store/kp3igrh6cc98045plyhf543ffdr5ndi9-nixos-generate-config.drv
installer #   /nix/store/6dkn3myzpzdxnzd43d38pwx9gp269jq2-perl-5.40.0-env.drv
installer #   /nix/store/l3bggg9j00k737r0kg01fs5jziza1is2-command-not-found.drv
installer #   /nix/store/ppyk10mg1a7iyi6a2g6xsfrx7dl60za7-nixos-build-vms.drv
installer #   /nix/store/pvq38l6yjwkbjq7q20g0drhjkbqwmjry-nixos-install.drv
installer #   /nix/store/r2d9rarcdx5fq5px3wsr8jd01ljk9gww-system-path.drv
installer #   /nix/store/v030acyxbbjvr7w0vlgakazl657k9bp3-dbus-1.drv
installer #   /nix/store/zq638frvgaykqzkz05mlhqj5w7qhwy8x-X-Restart-Triggers-dbus.drv
installer #   /nix/store/1bfkz03hhrrwrp154prv8akfa1c3a54x-unit-dbus.service.drv
installer #   /nix/store/1cfmwnzj203hpz79yvxgv26k3zy71vvd-unit-script-nixos-activation-start.drv
installer #   /nix/store/1q6vsa2lg3ywpxjj48yv0czqgk12db53-audit-stop.drv
installer #   /nix/store/gsn531rs7w9z0dh7wgzm2sirc6lx7n36-local-cmds.drv
installer #   /nix/store/ncripgh3s1ks4jvkazgljjzzngaw4i8q-mounts.sh.drv
installer #   /nix/store/1s7wvv5k3pp89615vy8g94a1yhlzvs30-stage-2-init.sh.drv
installer #   /nix/store/1shgd7lnrqfkckzcv0a8syzvknwdhgbx-unit-systemd-journal-flush.service.drv
installer #   /nix/store/1x5smygsr7sfbb9raz4q9x72k7jiv8jw-unit-systemd-random-seed.service.drv
installer #   /nix/store/bw25cfchn3amsf2911wnnvmnk7lsnpwg-firmware.drv
installer #   /nix/store/xmkpkgbiba8izs4ra21xzsmlng4ar1qh-linux-6.12.29-modules.drv
installer #   /nix/store/ydv9879l6xi7zrp09h5ndrxc7bi6zdwp-nuke-references.drv
installer #   /nix/store/1zb85sxwd0savxibn4v25hshj2zq5xlj-linux-6.12.29-modules-shrunk.drv
installer #   /nix/store/21d8qzd61z8m2sjb2nf8gzq0abszm98f-unit-systemd-pstore.service.drv
installer #   /nix/store/21x9c842brg96k3d5z28c1ls8wjxzc40-ensure-all-wrappers-paths-exist.drv
installer #   /nix/store/mmw99sb3876qzid9bsvcgsznmpsgahkk-systemd-default-tmpfiles.drv
installer #   /nix/store/zkhqrv5ksdzhivc7vfihi9js5kbs29ws-nixos-tmpfiles.d.drv
installer #   /nix/store/a6s3psngnw1in9k1j4hl656j5a43sdgj-tmpfiles.d.drv
installer #   /nix/store/6vwvg8ckrz0j1mkisl3likwfqv6yml06-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
installer #   /nix/store/28xii889bwbjhsk2q01hvfivwwmc9mii-unit-systemd-tmpfiles-resetup.service.drv
installer #   /nix/store/9sbxhy0ks5kp85ywz5a8a8adkziqky5g-localhost-hosts.drv
installer #   /nix/store/ypna9h1z37845a1579waqqjz9cmjj6kr-string-hosts.drv
installer #   /nix/store/2pkkxpb68vycavdkxjypal5pp20b59h4-hosts.drv
installer #   /nix/store/2y1w2ikl0s17lxh8f5dhnvc269hizixw-user-generators.drv
installer #   /nix/store/4j8ki2fnn9fxrnppycgbhsyw7f94y7bf-etc-shells.drv
installer #   /nix/store/6l59v4vv4rgby7zncaphyc00iayf67jr-useradd.drv
installer #   /nix/store/6p3720lg0rmvrgy9nhbibkyip83ap10c-locale.conf.drv
installer #   /nix/store/8765a5hdys3kpik1zv564wix206hcmqy-etc-systemd-sleep.conf.drv
installer #   /nix/store/7nbr8hypxqn1ffxa4kci36pq130hsf9v-lessconfig.drv
installer #   /nix/store/8j8q5jrlp489lgsclh73dwclq3g0wg8c-set-environment.drv
installer #   /nix/store/9755a3hyc8h72m5pd9wkc1hykx7jnyji-etc-fuse.conf.drv
installer #   /nix/store/9v6gps9idl8xffd3kfswin0qns31kvb4-etc-systemd-oomd.conf.drv
installer #   /nix/store/agj5yv589vrmpmp96zgmbrx6794qf1i8-usermod.pam.drv
installer #   /nix/store/c0d914px30nhzwdw7xfjq7wh59slrs40-etc-netgroup.drv
installer #   /nix/store/cimm4771y5q8dpn65iyfh630mlcn06bi-etc-bashrc.drv
installer #   /nix/store/cjgb67v079wlkaqcl4kqk3agcypraf3y-issue.drv
installer #   /nix/store/cvvm1npcslhk9bnpszk6xgcvrrb9a9q8-console-env.drv
installer #   /nix/store/cwi1j2gpc70zk32h7isdh7ijsv9ly224-chpasswd.pam.drv
installer #   /nix/store/d5az6ca61g1aczakqb6pvaraqighz9vm-etc-modprobe.d-nixos.conf.drv
installer #   /nix/store/d9c0l4spyj6psy16njxhxjppyc8mzllj-etc-dhcpcd.exit-hook.drv
installer #   /nix/store/df8h37yz2yin9cnnnr8vd2jnv6jmh730-etc-ssh-ssh_config.drv
installer #   /nix/store/dff2rphyqnhyn5lckv666fiqbam24b65-userdel.pam.drv
installer #   /nix/store/dj4ank88xbv1vd3nd0x1a79ph8nd16id-systemd-user.pam.drv
installer #   /nix/store/dm8ihfb4y4shpjgjwmnpjsz9x999wbca-passwd.pam.drv
installer #   /nix/store/drf1s2bvfjnvsdwrnn1p8ps32zd1xy8x-fontconfig-etc.drv
installer #   /nix/store/f4j8b8dp6049wkhg17l4hj6gmj31x99m-sudo.pam.drv
installer #   /nix/store/fcpk2qpyfagy0qpb4463lz0mdqywmvm4-etc-systemd-journald.conf.drv
installer #   /nix/store/hjv56mx70hw2dvgslcpn383a8l7c17np-unit-dbus.socket.drv
installer #   /nix/store/i2s4vh09ywkhq343xsv90znlkm3dmf3p-unit-systemd-tmpfiles-setup.service.drv
installer #   /nix/store/p6nn5k33614mslkmg7gmnp575vpqvbw5-unit-nixos-activation.service.drv
installer #   /nix/store/fjagn8p8bhj484dbz4j6zpnlkjmrnf4p-user-units.drv
installer #   /nix/store/g16g4n9v5w2wvbscwgyx6p8kk0z87ai3-etc-nix-registry.json.drv
installer #   /nix/store/g40s1dqv8dahf28l0svcwjbny05324mb-groupmod.pam.drv
installer #   /nix/store/gbvhc7r63gv4c7zj8sb9lz0k3fd1w304-etc-lvm-lvm.conf.drv
installer #   /nix/store/gchawbjl4x84jn45g1hdbszwkpz9mb5f-chsh.pam.drv
installer #   /nix/store/ch9bcr7x47ddal978l8kj2c1ab1rc3q6-sudoers-in.drv
installer #   /nix/store/gy0lllqdv3p3yh6vw76phqvlqw1fahjv-sudoers.drv
installer #   /nix/store/h1vcqyj19x32d671011vzkdd0zxgp3qn-vlock.pam.drv
installer #   /nix/store/h2m1qcw6798lclh6jqxayjrka4p6bwkn-groupmems.pam.drv
installer #   /nix/store/havvsqaigyw670qyybh8qswpr66yhpyp-etc-host.conf.drv
installer #   /nix/store/m83cpipmalr9gmjydird7g1bxkpkdygv-systemd.drv
installer #   /nix/store/hh0j4jyslhicyg0hpgj7l9z5dzwgxgyh-50-coredump.conf.drv
installer #   /nix/store/i2kvc62n1g39azxmvf05isqbi58knj54-etc-systemd-system.conf.drv
installer #   /nix/store/id2gyfpr5x8yckmn4hsdvypiwvm59qvc-etc-systemd-coredump.conf.drv
installer #   /nix/store/jayganhb5kzbz4nad4bpqfgd4a1vwb5b-runuser-l.pam.drv
installer #   /nix/store/k3xx1gqd5mbga6nr7g2yh21nqlnqk27k-etc-systemd-logind.conf.drv
installer #   /nix/store/kghkm394silgcykj13czhx3x2yv9lqmx-login.pam.drv
installer #   /nix/store/krimzzr1jrg0m6h5vsfx42p7cijrcwia-etc-systemd-timesyncd.conf.drv
installer #   /nix/store/lcbgscv22ssx06l2al7dfzhs4mzb2pyn-system-shutdown.drv
installer #   /nix/store/lh984sn042pgkrwz400bqq7n03vwz5q3-etc-systemd-system-preset-00-nixos.preset.drv
installer #   /nix/store/m6l0ja9x6s7saig0ai0sq14jvb04l6xc-etc-resolvconf.conf.drv
installer #   /nix/store/m970rl1j8vx11gw19ryvwzcn9wf94gyb-etc-os-release.drv
installer #   /nix/store/mnh2nf6yykdlp8bsxycvkwfvpclfdidf-etc-ssh-ssh_known_hosts.drv
installer #   /nix/store/n3xhz6z65i9r7vq7g6ymvjpk965pv56s-etc-profile.drv
installer #   /nix/store/nlrwd4kxv0dqmh2qp4lwg9if0khgg2kk-etc-man_db.conf.drv
installer #   /nix/store/nvqqwmm0hnyx8bbmwfmz9d93nskzw3ld-hwdb.bin.drv
installer #   /nix/store/nyxf5zfvm55d3g1phkff1wdzw3q2s3pl-groupdel.pam.drv
installer #   /nix/store/pgq8h0jx5q0qdpqmsbg4bc6m1m0qj0zn-other.pam.drv
installer #   /nix/store/qbi8400r13akymgyh0xw6b74yhc66dl4-etc-nanorc.drv
installer #   /nix/store/r0dwmix81fjzjjliy8j2jn70v88wf2hy-etc-nscd.conf.drv
installer #   /nix/store/ryny2bpf8x08vyh1zpnbp017wggxwfqr-useradd.pam.drv
installer #   /nix/store/s7g3vj2vjwizrpi947bxl65my7jm6y2w-system-generators.drv
installer #   /nix/store/sc448cdnkkgx79skf15vsskympdbq29v-groupadd.pam.drv
installer #   /nix/store/sk0ybp3z9ifvv3m7d8vpi7zx7rzjb2av-etc-fstab.drv
installer #   /nix/store/sscvq2mvcbh1qglvv8h7cha0bpmzwa30-etc-sysctl.d-60-nixos.conf.drv
installer #   /nix/store/v5rimlc8gij5fvigd64jwhs0z17pmgf9-su.pam.drv
installer #   /nix/store/w098n9syll0cmmjd4rmsakzpnim03bg1-etc-bash_logout.drv
installer #   /nix/store/wc5013942hgzp945zdy5q9qrz1y15hcq-etc-lsb-release.drv
installer #   /nix/store/wdg58m6my4s88b5hn8vldnv36dhl3m2d-runuser.pam.drv
installer #   /nix/store/wncb207skfl9i6bi2fwaiw3cccl2431y-chfn.pam.drv
installer #   /nix/store/x1gimzhjb7yacwdg9bpwwxjw5gkms0c7-vconsole.conf.drv
installer #   /nix/store/x2x4k2j6pi99kcvf1hwb2kbg5613qhv1-etc-pam-environment.drv
installer #   /nix/store/xbcigdk89grgvm47x4r3xq8ppmqxhw3n-etc-hostname.drv
installer #   /nix/store/xcyx4b53kilfpd339n6lka21rhi2589v-nix.conf.drv
installer #   /nix/store/xzhvxjm5j9gv6fkhflxsiscf4rcd44ar-login.defs.drv
installer #   /nix/store/yhfvqnm1n4d9hdl2p6wmp584jir7l6m1-etc-modprobe.d-firmware.conf.drv
installer #   /nix/store/3568q3wlwa565srh9911ih21cd825w8n-unit-serial-getty-.service.drv
installer #   /nix/store/f90m18fr9vvx402bjyayjw7cy3pb3m2r-unit-script-post-resume-start.drv
installer #   /nix/store/3xmh2c0li77s5bglwahxg103rp3cczgf-unit-post-resume.service.drv
installer #   /nix/store/4vry9dkxh92z9zr734431r1ly7n3gglw-unit-kmod-static-nodes.service.drv
installer #   /nix/store/5sdbrwwajnhbgwsc97asyj06hqfv766w-unit-fs.target.drv
installer #   /nix/store/dylikswab97yvz7fc4z0bwc2vfbj3w4h-mount-pstore.sh.drv
installer #   /nix/store/6mc064pi420qy3ksf0jzj9pm44cagh3v-unit-mount-pstore.service.drv
installer #   /nix/store/m43bf0w9arqhs1fjpvwdrpz7qgy91951-unit-script-nix-gc-start.drv
installer #   /nix/store/6zf6y4g8jipwrrfk5c1kssfg81dval1s-unit-nix-gc.service.drv
installer #   /nix/store/7s4wnf80kdw84ac70dbagqk5d0d4c4dl-unit-post-resume.target.drv
installer #   /nix/store/7wmd2kca0lybdwsgaxxriwah7dpyrs9h-unit-user-.slice.drv
installer #   /nix/store/84xry5ls83dirm8h9s8ywiv67imin6qg-unit-systemd-logind.service.drv
installer #   /nix/store/8lh74y0y40i4mjxy3ccjlkjhjr8cg8vk-unit-systemd-remount-fs.service.drv
installer #   /nix/store/8rbwbva61xd5iy98p3rh0bmr5szizvrc-unit-autovt-.service.drv
installer #   /nix/store/963mhllc079bnbp6wbqb0bfffr5d4303-unit-systemd-fsck-.service.drv
installer #   /nix/store/968c97vg6qvm807brxqhsp9kv2aias18-unit-remote-fs.target.drv
installer #   /nix/store/96b84dkl8xhqlh7gmm9wg59y5sbq2kdg-unit-systemd-journald-audit.socket.drv
installer #   /nix/store/9b74v4zlx6k62y99qj74y8zmgfazwq71-unit-systemd-timedated.service.drv
installer #   /nix/store/nknjfz90wdncrgclfcabmivxbqf0lzw4-X-Restart-Triggers-systemd-journald.drv
installer #   /nix/store/ajw4pnsjf821xqb2ry6fyfn0kvci1jsd-unit-systemd-journald.service.drv
installer #   /nix/store/azz7i5n2rf2xpp782xrnaaa86ry2rnpj-unit-nix-optimise.service.drv
installer #   /nix/store/bgxvxzm3d7d3dq0lsw04a442gfafqb6d-X-Restart-Triggers-systemd-sysctl.drv
installer #   /nix/store/b30gil61220k3qaf4fvz10jayy3k7y63-unit-systemd-sysctl.service.drv
installer #   /nix/store/b8imrh2w6a8rm0a1v567nlyb3y248c72-unit-dbus.service.drv
installer #   /nix/store/gs14hl4kmk5q6qb2aznjcxgp4npz3y2m-X-Restart-Triggers-reload-systemd-vconsole-setup.drv
installer #   /nix/store/bi7y4x2pfbyz7yzg0k3aras7n1q4d0h0-unit-reload-systemd-vconsole-setup.service.drv
installer #   /nix/store/8vi3msz5vv9r1caix1fygklzwkigd813-shutdown-ramfs-contents.json.drv
installer #   /nix/store/cayfdzwshr2n7l3kbb173hbnqbmndgdg-unit-generate-shutdown-ramfs.service.drv
installer #   /nix/store/cba686fh4zh3ld4s3fiqw5pqbs7l30xv-unit--.slice.drv
installer #   /nix/store/57pkmwg44080d68mpz26qsa856qs8mgl-firewall-stop.drv
installer #   /nix/store/z93nig38vkqsc24ms4lw7lj7wh2k4v0h-firewall-start.drv
installer #   /nix/store/qfv8krs8yg7dxcw0575vx23ag4z0v2dd-firewall-reload.drv
installer #   /nix/store/czxd5ll5jlm0dsd5rv2drc71vpk77yj0-unit-firewall.service.drv
installer #   /nix/store/dsrh9q7f0hpnd75ligjyscp7n7pf4div-unit-user-runtime-dir-.service.drv
installer #   /nix/store/fjcdahcx24lcbkwpnkhm9zf1wvia2fs6-unit-network-local-commands.service-disabled.drv
installer #   /nix/store/fjwyrx0bh0n4brfsa1s37xvfpmypp12d-unit-container-getty-.service.drv
installer #   /nix/store/jbdixx5i5p86vxhvccq08c1mm6w855mr-X-Restart-Triggers-systemd-udevd.drv
installer #   /nix/store/fmb078xkihms9m45lyzvnld7ad747ic8-unit-systemd-udevd.service.drv
installer #   /nix/store/frpfb4jxaid3lcv8xy7hlm16aryks47r-unit-systemd-nspawn-.service.drv
installer #   /nix/store/31zl78dgwsl3wk11kylv943j5ps9xi5f-unit-script-systemd-timesyncd-pre-start.drv
installer #   /nix/store/jsz7nxq9f3wn404vfk72w6sk1anl9hnz-X-Restart-Triggers-systemd-timesyncd.drv
installer #   /nix/store/g02vjhz3l04hn3r0z408q6mp14sp1419-unit-systemd-timesyncd.service.drv
installer #   /nix/store/h5bdwd9mlgp0drhwib40b3afmvn31zhn-unit-systemd-makefs-.service.drv
installer #   /nix/store/hbjlz1xhlr93671jzp4gd3vh8x9k6p8b-unit-run-initramfs.mount.drv
installer #   /nix/store/i3r43d292ixfnzsh6i8niw9q9k6jfbr6-unit-systemd-update-utmp.service.drv
installer #   /nix/store/ii7lbh3gnjmr401fykliivmqviyl1aja-unit-nscd.service.drv
installer #   /nix/store/jrjiamczxdxk8rxlhkqjiag93rph9wdh-unit-systemd-mkswap-.service.drv
installer #   /nix/store/vlp0zk8ncknl32c7dwdbwy0h7h2r4cdi-getty.drv
installer #   /nix/store/krzf5dl062895p94y67ckjii5dzsks2c-getty.drv
installer #   /nix/store/k5wii20zc8lxl5bvb5ksjj5qkq6g7vkr-unit-getty-.service.drv
installer #   /nix/store/gcfc4yccxhr8gh0hpd1lkmy3nghcq30z-dhcpcd.conf.drv
installer #   /nix/store/p2adx6b44m191dpq37f1yd7wganjsfv9-hostname.drv
installer #   /nix/store/vfn5bq4r5d74rxa4ykvgd5w7vifqvx8l-X-Restart-Triggers-dhcpcd.drv
installer #   /nix/store/vnd6pp7z9fd3cvma8pp4239dfp4iky39-migrate-dhcpcd.drv
installer #   /nix/store/l02jskhy3rgydws8jylr2llgry6b1vv6-unit-dhcpcd.service.drv
installer #   /nix/store/zsfbjf42pmsh0jcg5q4ybaismpr2134c-nixos.conf.drv
installer #   /nix/store/pjx9i6gfs0x8b6hca9jw3jva7zsysb18-X-Restart-Triggers-systemd-modules-load.drv
installer #   /nix/store/lb5w7k0qq53nr8bvfavdw7zkbkjlzxzs-unit-systemd-modules-load.service.drv
installer #   /nix/store/llflgmwj7jya6c71br7hpif44jfd4752-unit-systemd-backlight-.service.drv
installer #   /nix/store/m6xwz4ys30k33vg7axh8r6xbbhdrsgsh-unit-sysinit-reactivation.target.drv
installer #   /nix/store/3pkq5j3qx6dgxhm6nnflxldkzsbafp86-X-Restart-Triggers-systemd-journald-.drv
installer #   /nix/store/m9jpbsrphdxj9vpqwbw933sbcmkkf111-unit-systemd-journald-.service.drv
installer #   /nix/store/n5xjb76qmjnsnqb5dq4r9q7c8yn586pq-unit-run-wrappers.mount.drv
installer #   /nix/store/nw4ysyvkznm374v20y25b8892qzw457s-unit-serial-getty-ttyAMA0.service-disabled.drv
installer #   /nix/store/plwnxgghfjrajw67rqkgl3zi93n732kv-unit-serial-getty-hvc0.service-disabled.drv
installer #   /nix/store/9898n495y384h9862p7i8vw20bsz7ibv-X-Restart-Triggers-resolvconf.drv
installer #   /nix/store/wimpvk1wwibw9jizkah51pvvznd32v1r-unit-script-resolvconf-start.drv
installer #   /nix/store/q3m5rjlg4g2r3x1nww5jly7rngq23d00-unit-resolvconf.service.drv
installer #   /nix/store/r0p3n6zfbkhnabimhiz3nxn4afyxvssk-unit-systemd-importd.service.drv
installer #   /nix/store/s0q38rqwpd0agh3i4f6iahd8isxs2f3g-unit-save-hwclock.service.drv
installer #   /nix/store/qpd9mqspw9v0ngy3m2wvvqcngscjdj3h-unit-script-pre-sleep-start.drv
installer #   /nix/store/sr5vnvspg1ygbsgp4a0acb20iv4jjxam-unit-pre-sleep.service.drv
installer #   /nix/store/sxpgv5rdgwnrszyaxmn9g5hzwsmkfdkq-unit-systemd-user-sessions.service.drv
installer #   /nix/store/93ij794fz4inp863hws88nqzy90wj17r-unit-script-prepare-kexec-start.drv
installer #   /nix/store/vb4h31v3d8q1g4b7mzxqn37rlz166bc4-unit-prepare-kexec.service.drv
installer #   /nix/store/vzirc2a10valdig2bp8s9ih6k2dnnx68-unit-fstrim.timer.drv
installer #   /nix/store/w2s33612v3cyr7x4jmxwp2xb29a594jj-unit-systemd-oomd.service.drv
installer #   /nix/store/4gaamjk22d1r48rasi6npnr90g97ylng-audit-disable.drv
installer #   /nix/store/wdch4836a1702mnz60v94amikwhikvsn-unit-audit.service.drv
installer #   /nix/store/wki5sddqgnjnjz1606sv55hpdkq59cvn-unit-keys.target.drv
installer #   /nix/store/blrdb986a90m9chrs8jnhhl4dp0sfg7h-unit-script-suid-sgid-wrappers-start.drv
installer #   /nix/store/wqd7vsxp1yr82la9951sm7kqidjmv397-unit-suid-sgid-wrappers.service.drv
installer #   /nix/store/b4bfhv3bg7vds6j6b6a3nh2dwls0f8q3-unit-script-container_-pre-start.drv
installer #   /nix/store/i62xp2w1wz153f0fqni2v6h94lxfyx7g-unit-script-container_-post-start.drv
installer #   /nix/store/fimvkmij9l3sakhanxchdp1lahzl97wn-container-init.drv
installer #   /nix/store/r0rbzfn0cq21c857qy5aikbs5vxbrg9v-unit-script-container_-start.drv
installer #   /nix/store/zsn5y8lhixbji76wmwrncibi6d0bg3yl-reload-container.drv
installer #   /nix/store/xzaw4lfrv6p0mv1yp1f2jx9lr557g0v6-unit-container-.service.drv
installer #   /nix/store/y6yrcx10gv7m18vpyxc47wmbcbzbq8w2-unit-system.slice.drv
installer #   /nix/store/2gz5qkf9wk7r1gzbf2j4z670yd55bwac-unit-script-backdoor-start.drv
installer #   /nix/store/yscrld18x5xacbyj1kfl6qmsh5iwsvns-unit-backdoor.service.drv
installer #   /nix/store/j3lsqnlcf6b01ff9qk0f72709krbzbp2-X-Restart-Triggers-nix-daemon.drv
installer #   /nix/store/ywbkdphpfxz7f29m8h00k91qzi7sdyyi-unit-nix-daemon.service.drv
installer #   /nix/store/yyjvzd5nn788b5kqz8vakdim8zkpgqlc-unit-systemd-udev-settle.service.drv
installer #   /nix/store/zrli7cyqcra5c4n01mz34286z90578wj-unit-multi-user.target.drv
installer #   /nix/store/yq8vz33bb8z47pc7ihwmifg0z7fp1r7s-system-units.drv
installer #   /nix/store/ywnn7hipcbpady4iqwixcv279fwga1fa-etc-systemd-user.conf.drv
installer #   /nix/store/zasvwkaqrmia9kak22064908hwa71y8q-etc-nsswitch.conf.drv
installer #   /nix/store/2fz5rn2ir1zc8310klqqmfg0836l691f-etc.drv
installer #   /nix/store/34ljbvcscmb6lv0ih3ppwdrc0ag8yp94-append-initrd-secrets.drv
installer #   /nix/store/59ag41y5x1d2s5zvmibhbfwr42d7vj1s-perl-5.40.0-env.drv
installer #   /nix/store/9ahnbxk99x7a6g8f8620nr24rsp6cv27-check-mountpoints.drv
installer #   /nix/store/a3pdxyqgfm53d4vsym3rcm841dhfsggz-keymap.drv
installer #   /nix/store/axmn7hz8fk1p9m86qcnj9fh9k5faqjba-extra-utils.drv
installer #   /nix/store/fm5fkgyk5db7l29ph4cy2ihrk3vapyf2-udev-rules.drv
installer #   /nix/store/q0nf8r9cqbk6k6rplbjq643hvqpc668m-initrd-fsinfo.drv
installer #   /nix/store/rzajq0fmpc96vfjsr3hzk9dn6bb43qaw-link-units.drv
installer #   /nix/store/9jxz101zi23jqqy39ggld0w7sgrp00hc-stage-1-init.sh.drv
installer #   /nix/store/azrzplp1r1s9ad17pfj7v6yfxfgb90q6-closure-info.drv
installer #   /nix/store/ccb7nv89ci5x0kz4jj51kpalzdwhcp7q-perl-5.40.0-env.drv
installer #   /nix/store/gcdx5r58zvmdfihck8vfwj7vxzc3apji-hashed-password.root.drv
installer #   /nix/store/hfcr90w8dpn9qnx5rj29f5gsvz9wxdsj-users-groups.json.drv
installer #   /nix/store/hhfw686dm52156pncqsnhypylhqfzrp2-pre-switch-checks.drv
installer #   /nix/store/kisjn8k32y5zxxcw4y22a55r2pnwrz9r-initrd-linux-6.12.29.drv
installer #   /nix/store/k04qzwy4rdglgh0l36gghsz8i3bq5nah-boot.json.drv
installer #   /nix/store/lw55yjadf95n4ljsq8x94arcmkqlc0cj-make-shell-wrapper-hook.drv
installer #   /nix/store/x8pksxx2psayq3vja359jmqw56hjb8ma-systemd-boot.drv
installer #   /nix/store/ys17gc46pvvisbs3bpgks5pv7qgc7fnc-copy-extra-files.drv
installer #   /nix/store/mf0q9vhi076xr061c6wfrzpnqvhrr1kf-systemd-boot.drv
installer #   /nix/store/qy9d81ycfgdq5mw64kcwih1fqvr9hmf0-install-systemd-boot.sh.drv
installer #   /nix/store/b9nkn17namhyadx5mrjjgjkly3dyk4am-nixos-system-thatworked-25.11test.drv
installer # these 331 paths will be fetched (0.00 MiB download, 1342.51 MiB unpacked):
installer #   /nix/store/bjs1lx3zrjhhfbfxzsb436x4wdrjjwzb-ShellCheck-0.10.0
installer #   /nix/store/ccy32hi8wvjj1im3dbjld658rpvl226n-acl-2.3.2
installer #   /nix/store/fg95f4mdhfsw4w9fc8qqagvf2bwmxra8-acl-2.3.2-bin
installer #   /nix/store/75rm5cbmw9vx3rww6i2c2mbiazgyflia-acl-2.3.2-man
installer #   /nix/store/3fqsrmsjdpfpy6dyxymbg6r01f9y39ln-attr-2.5.2
installer #   /nix/store/7kbm5h1w9vh3xfgdg159h2v1igccwilv-attr-2.5.2-bin
installer #   /nix/store/8da9y2fdm38av4k081kmhzdajz2pi1bk-attr-2.5.2-man
installer #   /nix/store/chixvnsfw8z3ig9xypsd49s53q5ckvmq-audit-4.0.3-bin
installer #   /nix/store/x7jlpmc3lydqav4h7kpb8r5kfrsg81bm-audit-4.0.3-lib
installer #   /nix/store/2fkijxw8fmjjcnhi9kpsfmmr5j0wffbb-aws-c-auth-0.8.1
installer #   /nix/store/0yrjgq9kk5xpn3nx1dpyds5rbydxldiz-aws-c-cal-0.8.0
installer #   /nix/store/miapf2w4v66rlriq7vips959a3dwi899-aws-c-common-0.10.3
installer #   /nix/store/6mqbgrcq5bkanxl2d4lwl28lpd3dc4k2-aws-c-compression-0.3.0
installer #   /nix/store/iwnhs89l18wmhkxw8gsjd4i49dcfm361-aws-c-event-stream-0.5.0
installer #   /nix/store/7q4f1qsvvcirmqn0zhvf1g7ff2fagsfm-aws-c-http-0.9.2
installer #   /nix/store/xqcakncnqfw2x585s8xkd293afdpqv0g-aws-c-io-0.15.3
installer #   /nix/store/d2qp3cjcx19mb6rxzlj80p9f5cxaqyzm-aws-c-mqtt-0.11.0
installer #   /nix/store/2j6y4x9szzmljrmvk3a4ns7w7ykrpv61-aws-c-s3-0.7.1
installer #   /nix/store/cmd314sx4yx70qrp6ilvy2m1layj1l78-aws-c-sdkutils-0.2.1
installer #   /nix/store/0j79iljrszjdv7kg7mszikh48905rim8-aws-checksums-0.2.2
installer #   /nix/store/bwpiqrgilyl6fxhg6dzgn1gmrpbvsd7s-aws-crt-cpp-0.29.4
installer #   /nix/store/fmn6d0cqdzgpqbgnvbmg66v0fg64cm0l-aws-sdk-cpp-1.11.448
installer #   /nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37
installer #   /nix/store/dzsm7vcl28apk0h4ycrm16f0m7i81kwa-bash-completion-2.16.0
installer #   /nix/store/0lg0kxzr3j67sl6ydrkcmcqk01jg89aa-bash-interactive-5.2p37
installer #   /nix/store/s8dwwp6wz73yr946a4sjsal4ijljv3m4-bash-interactive-5.2p37-man
installer #   /nix/store/a007fbn2rcyc5xdd0z5b13pf99lccy6w-bcache-tools-1.0.8
installer #   /nix/store/hvbbpkgvzdbi90fb6pb8flq49xsxahvs-bind-9.20.8-host
installer #   /nix/store/7lwz8xvj2cvjq86nkg5074m2lxjbszrs-bind-9.20.8-lib
installer #   /nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44
installer #   /nix/store/hx62im27ilpyk0vvq378vm8yjczmpfq2-binutils-2.44-lib
installer #   /nix/store/w15hq70dsym1gzv44bzrxqnclmf9hx6k-binutils-wrapper-2.44
installer #   /nix/store/wrpl4c9l20p0r7b4d1cbkcs371qpb0lx-binutils-wrapper-2.44
installer #   /nix/store/c18ckk7rhff44bcmlw849y1hl4gns8ka-boehm-gc-8.2.8
installer #   /nix/store/qva0l3ql39mzya2khrfbczrgbw71ivhn-bootspec-1.0.0
installer #   /nix/store/iv1q9rr29amw97pfnb4z0ngw8z5wja26-brotli-1.1.0-lib
installer #   /nix/store/r5gjqancw9292ql5snwwyb988aj905a9-btrfs-progs-6.14
installer #   /nix/store/8accbl00aqpq792rcvp4gzs6gwim0c5h-busybox-1.36.1
installer #   /nix/store/pckwam3hfwigipmzb3a4qdwyyyxqckyc-busybox-1.36.1
installer #   /nix/store/ggvlz936pk89fyilp1cir4gy0zf9kf24-bzip2-1.0.8
installer #   /nix/store/pr9m3w6jp1rpdq69a5yzibb3rybsr84f-bzip2-1.0.8-bin
installer #   /nix/store/fiv4qg6hlq2rw42mgvmgvxf0xqxzm9jy-bzip2-1.0.8-man
installer #   /nix/store/jc7fgy3pl7mq4i1km1q6vz99s2jxn211-coreutils-9.7
installer #   /nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7
installer #   /nix/store/wcxrl3fg26mxn97b8k961gmrrx25nl1g-cpio-2.15
installer #   /nix/store/7fazm7ldgnl6cn5pjs57z7sn0fw28yal-cracklib-2.10.0
installer #   /nix/store/nigddwa34fvzf56zj83jhxl80fdkh19d-cryptsetup-2.7.5
installer #   /nix/store/dxgrykw0d6rzxkilf8pl4rp308311xjs-curl-8.13.0
installer #   /nix/store/q8i9ywjn4pkjk5sfx26jg35870dfnp3i-curl-8.13.0-bin
installer #   /nix/store/83g8mdy735nf01d77nc2pxgzwz977dpf-curl-8.13.0-man
installer #   /nix/store/q1h4252v70n4snx4mghzfsvn8q5f2q59-dash-0.5.12
installer #   /nix/store/wi9fl2wkpghw14mg4gxis2wxq67vx8x6-db-4.8.30
installer #   /nix/store/9g8k2dsdlwg41r1yq8fc7by9gxwa1lcd-db-5.3.28
installer #   /nix/store/rn95vmivyasb341l4capfn50w6jc0y0m-dbus-1.14.10
installer #   /nix/store/lxhm8p0r10hvl5rxfa1v4ll021c8mplb-dbus-1.14.10-lib
installer #   /nix/store/rg8phim3jilwjffkan2y24hzd70h9q8n-dbus-1.14.10-man
installer #   /nix/store/78i97d6r5db10d1myygqwbvhk34clfb8-dejavu-fonts-minimal-2.37
installer #   /nix/store/pp4lcm68fyf921mrzhp9nrgqazraafzi-desktop-file-utils-0.28
installer #   /nix/store/5lwsc0813pnhlmn29n8bvp7bw2zqdwbi-dhcpcd-10.1.0
installer #   /nix/store/i8nil66qv76365h4r6l5krpnxfllc0y6-diffutils-3.12
installer #   /nix/store/jlim5yk7j1ln5r8zd4g3w5avwvn8ds5y-dns-root-data-2025-04-14
installer #   /nix/store/9w3469ivwc6x3m9np009ccp6ymryr552-dosfstools-4.2
installer #   /nix/store/vz58bdkqbcn7hrqdv2xz2gkgd0r8kbhq-e2fsprogs-1.47.2
installer #   /nix/store/wxqkxixw4s6zkxp7jvx2hsazx4ck4gzp-e2fsprogs-1.47.2-bin
installer #   /nix/store/sxymfmyny9j7lpmj00ylznx4r06habjx-e2fsprogs-1.47.2-man
installer #   /nix/store/ka8y9c8bi04l409qyl43447nd0vyiang-ed-1.21.1
installer #   /nix/store/dygxn3fyjvh8nqyj6d6vk336hxqvwlc0-editline-1.17.1
installer #   /nix/store/h28pcmaska0wsxa5436dvz1yq17331nz-elfutils-0.192
installer #   /nix/store/h5cjld2rmb1kb7r1wfg3jr6qgkh65nky-expand-response-params
installer #   /nix/store/krv43dp97q5k7srj829d6kzm1r82qaif-expand-response-params
installer #   /nix/store/cqqcr315byp19ym817if794nrhcaq2b5-expat-2.7.1
installer #   /nix/store/bzn76sm8pwg5hjnz3zja390bih97a34v-fc-00-nixos-cache.conf
installer #   /nix/store/91c4qyshq4rnr4223nrf0w06i5v9d41y-fc-10-nixos-rendering.conf
installer #   /nix/store/ss7kvh76hi7z7k8b8g4xarmww41iyn12-fc-52-nixos-default-fonts.conf
installer #   /nix/store/p0q16r3wpiz8abik8rl48kvl2qs1kcjq-fc-53-nixos-reject-type1.conf
installer #   /nix/store/mb96crrll7xjq3ln64dbabgcsc5cj33v-fc-53-no-bitmaps.conf
installer #   /nix/store/amgr0d9pr825lgjq9mwhy2jjibkbhvww-fc-cache
installer #   /nix/store/8r4xxbrvb9fmv9j0m224q7cb4jr5y1pa-file-5.46
installer #   /nix/store/gfy34p5dxs9i4bll3h67xsks6s88irx6-file-5.46
installer #   /nix/store/ssqqihygjbkra4b04rjmi6rp2mklfr6x-find-xml-catalogs-hook
installer #   /nix/store/x2fl51igajig0r3njllwajrkv2n5k70p-findutils-4.10.0
installer #   /nix/store/kkhpm605l6s5gdgyx48idrd4h484r108-fontconfig-2.16.0
installer #   /nix/store/w9zaiq2cid5n8rar16dc5vm9n6ncia4a-fontconfig-2.16.0-bin
installer #   /nix/store/144vhivl0hc8jx0qhd8xv75ppqq0lk3r-fontconfig-2.16.0-lib
installer #   /nix/store/himm05l91xzlshz4sy0h4v3q1wngk497-fontconfig-conf
installer #   /nix/store/34ll9bm2s962hfsnmm3c7iskaa9y3xwp-freetype-2.13.3
installer #   /nix/store/r8ab7lf0m5gksw303g28lycrvykwyn7v-fuse-2.9.9-bin
installer #   /nix/store/j9ynkv19i3c4nbdg98z13fch5y2i9cy3-fuse-3.16.2
installer #   /nix/store/wfsgv5j1m4jjxz47r9cdcg28cy855n49-fuse-3.16.2-bin
installer #   /nix/store/w546a7wymm2nacladlwharqr2qrplf07-gawk-5.3.2
installer #   /nix/store/xm5scn9m7vay28mp8673qdrix801lcf8-gawk-5.3.2-man
installer #   /nix/store/nnsfrpjjdfj1g8ydgv6g4lxhlxkqwalb-gcc-14.2.1.20250322
installer #   /nix/store/gd2iijcd4yaglkmkz3csbbvg81nd3k7x-gcc-14.2.1.20250322-lib
installer #   /nix/store/cbq7lhd043rwg76bjkxwgx0qixiqbwjw-gcc-14.2.1.20250322-libgcc
installer #   /nix/store/m5lx55lwrvcax2lwfv83793i2b8x6r2w-gcc-wrapper-14.2.1.20250322
installer #   /nix/store/jqg2irbgdjpm6q2ydmdwgrafjz42k2pj-gdbm-1.25-lib
installer #   /nix/store/y78mq9cgr9d4r07lyf0fvchrr4q2gynv-getent-glibc-2.40-66
installer #   /nix/store/sjn5dv5h5qn8jzk1r0ndd9jz189x4nz0-glib-2.84.1
installer #   /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66
installer #   /nix/store/bdxa2nz7mqyxj7nc2xsx7hyi44cisdc0-glibc-2.40-66-bin
installer #   /nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev
installer #   /nix/store/s8kva087mabyyw9spf8dx8lj0qa0i4sh-glibc-2.40-66-getent
installer #   /nix/store/vqxxa3fv9ycznypj3q6da9z905w1cjl1-glibc-locales-2.40-66
installer #   /nix/store/3h43avk5hd4n97ff8j9x3ayiqbx26g8r-gmp-6.3.0
installer #   /nix/store/vra1bjfqj4m1sqiwavnysr8d5aaq1mmr-gmp-with-cxx-6.3.0
installer #   /nix/store/xmdlv9xmhyiqip377326ph94k1ipndz2-gmp-with-cxx-6.3.0
installer #   /nix/store/s113wd4c5ar6b3igfwb0fh9mr98biidq-gnu-config-2024-01-01
installer #   /nix/store/f5qzw97sf24p9nr550sr7gipnpkaw82a-gnugrep-3.11
installer #   /nix/store/70m1f7x3w15kql42y62ipcd8mglajlnc-gnumake-4.4.1
installer #   /nix/store/pjidksknn397dg95pfbmdiwll9d5s7m4-gnupg-2.4.7
installer #   /nix/store/qarfi1yp1r71kqwbxipncgnsj5qsnm69-gnused-4.9
installer #   /nix/store/f5yxfmqii6xaa5fcwz27w8xp1l9f7d7y-gnutar-1.35
installer #   /nix/store/04cbnw1mk2i87v4sw69620kxwpcqxl1x-gnutls-3.8.9
installer #   /nix/store/j5dyxky3smm6383h7fgb4y311dblhjrn-groff-1.23.0
installer #   /nix/store/9l3knr9gn2mi7wkra6s56dsrkfhhk37i-gtest-1.16.0
installer #   /nix/store/qa16h93sy4yqqn7xyqzsilgxlj9fh4a6-gzip-1.14
installer #   /nix/store/qzsh9lhc87i64zlavc2g528mr8a5g1dl-gzip-1.14-man
installer #   /nix/store/wi3gzl1bfln0qmd9nv6m7xpp7k6ndah5-hicolor-icon-theme-0.18
installer #   /nix/store/sv8ld1790hffw8j70a1zw3k5l9aji213-iana-etc-20250108
installer #   /nix/store/s7hwdphi9xn4n7mj8nrvra3dskfn0hbb-iproute2-6.14.0
installer #   /nix/store/gwwi7h74zh72414r50q99pnrqgi86l5s-iptables-1.8.11
installer #   /nix/store/m3drpz1z0bwhgvl5ykg3af5z4w14x1w9-iptables-1.8.11-man
installer #   /nix/store/mgksc2h298wsxns4rjybx1g5yz38fkpx-iputils-20240905
installer #   /nix/store/g6f21pjpg0rkw3skrlny47qa876vcmss-isl-0.20
installer #   /nix/store/avqpp1iq9g5b6ba05hpl78xfdih1lczy-jemalloc-5.3.0
installer #   /nix/store/i06c1lzmf07gg33mjmfp0564inxplfq5-jq-1.7.1
installer #   /nix/store/j6q3c3rzxhv3rz9y821qylgafi3jbsl8-jq-1.7.1-bin
installer #   /nix/store/w7n2qywnma4af1m9xqz8y67rq0jn6an2-jq-1.7.1-dev
installer #   /nix/store/is69fdxs8f58kbq5j5dxf9gdvf337isq-json-c-0.18
installer #   /nix/store/fzkqp175d6mf5jk9jxm2l4k31jgl1gcr-kbd-2.7.1
installer #   /nix/store/573cnxjb82znn1rrjmvrr20klfk4nvd2-kbd-2.7.1-dev
installer #   /nix/store/hm5nrsgglzhxh9bz5n60jw095pnca0l6-kexec-tools-2.0.29
installer #   /nix/store/bpz5q12j0yz8s67n0dd6qhaq54b9apc8-keyutils-1.6.3-lib
installer #   /nix/store/zg6ihqcjn6s02dyjc4vhpcw084g1fmk5-kmod-31
installer #   /nix/store/711ikxnsxsww1pfl6x9cy9xlzjm8m0wq-kmod-31-dev
installer #   /nix/store/0k8rzi45lhhray5yl5cfzpkp21gw5hpi-kmod-31-lib
installer #   /nix/store/lv19pdrzcwpxficr786hnvhz3xvzz9ly-kmod-blacklist-31+20240202-2ubuntu8
installer #   /nix/store/5g2y8f5wipjgnj34f2fn2b4kg226fr4p-kmod-debian-aliases.conf-30+20230601-2
installer #   /nix/store/lx0pwmqlvnrbjj3xwsks4z5dq6k4v6nc-krb5-1.21.3-lib
installer #   /nix/store/k9mapvphbdh0jisalbdy9rkflh35r693-ldns-1.8.4
installer #   /nix/store/444hdnczqrcgghic7c7c1kc072hl65j9-less-668
installer #   /nix/store/02pjdr8z1a5cldg2mfy7pk7fpcj56vwd-less-668-man
installer #   /nix/store/vi630mhy6bjwnai5ra38ki0v06y2rjq9-libICE-1.1.2
installer #   /nix/store/9ximzgrc62q8fp226bcxzirpj32h5sxs-libSM-1.2.5
installer #   /nix/store/qpdihpa4cpdf4dwg3flynn3h7lma0b5c-libX11-1.8.12
installer #   /nix/store/zs3i6si1az9rhsfijg4rf4jsfa2yrxqa-libXau-1.0.12
installer #   /nix/store/sw4q56rir5bfsp5c30yk544q4sqg3f5y-libXdmcp-1.1.5
installer #   /nix/store/spkkszl5x17phl0xx531lyn5my5ghbcz-libXext-1.3.6
installer #   /nix/store/8afcbgkfidpp73gy156wrdn8igd9a5s7-libXmu-1.2.1
installer #   /nix/store/f5fr0vaj9azshjfydpynhcncrqjamgri-libXt-1.3.1
installer #   /nix/store/0gc3hydka5js0dszy05xhp8f98pprbmh-libaio-0.3.113
installer #   /nix/store/wrdqi91968zfh7y610w8x8mnc5jajmni-libapparmor-4.1.0
installer #   /nix/store/0hlpsg00wbj3zczpzh6m2ygqdq82q768-libarchive-3.7.8-lib
installer #   /nix/store/i2kfb3sz6x5yg2ss0k2h4i20kkxqz7sx-libassuan-3.0.2
installer #   /nix/store/1d7qdvbhv5dbwmwql19315gxv3xrg4cd-libblake3-1.8.2
installer #   /nix/store/0k1jc563q9damvhfc88j476c962hni1f-libbpf-1.5.0
installer #   /nix/store/nixrlif70garkz134xwh5hzjbmyr9vf7-libbsd-0.12.2
installer #   /nix/store/695knppp4dnb1hdyaqavv9qx3x0mz31i-libcap-2.75
installer #   /nix/store/70v3f9xzagavq2kvbrqw04m3sc6mcz4h-libcap-2.75-lib
installer #   /nix/store/dn93vra47bi7sy50fsv8bngmfpjwprih-libcap-2.75-man
installer #   /nix/store/v0z62pdrcw33kfprjdsvn7cha0yp1flh-libcap-ng-0.8.5
installer #   /nix/store/99lyfykvxcdc1dhgb2gaxr38kysvlyja-libcbor-0.12.0
installer #   /nix/store/y3vinap4b071j751wpv686nr4ngkbl6h-libedit-20240808-3.1
installer #   /nix/store/sngc42i3q828s8bgndlbmd3lks6s8vlb-libevent-2.1.12
installer #   /nix/store/ikic5fn58wk2crxywcs9qabbri77ilpw-libffi-3.4.8
installer #   /nix/store/dkw3nkfkhi8j82wbmhqjl77hlnjxfwv7-libfido2-1.15.0
installer #   /nix/store/pds0s0cb9ygpbqlnqf53ps1j350mzd39-libgcrypt-1.10.3-lib
installer #   /nix/store/83hazbl17sca8nkax356x3zf99hhwkrm-libgit2-1.9.0-lib
installer #   /nix/store/2kdnz2m6snbqamm4j64hylslf0a90k8q-libgpg-error-1.51
installer #   /nix/store/z0qkayw4dwfxnmhx38jah23lmc6npwfa-libidn2-2.3.8
installer #   /nix/store/wc3drk5srch4jj376mbirz8hg6ppcm2f-libmd-1.1.0
installer #   /nix/store/32372q74c74kzbqh50kq0r2w5zmj5kqp-libmicrohttpd-1.0.1
installer #   /nix/store/hqjkspvxb1z7acqi2cmca9aajvyxg7k1-libmnl-1.0.5
installer #   /nix/store/8xw6hh413m8926i8wablzkjqcxkvfs8l-libmpc-1.3.1
installer #   /nix/store/rz7rn34y55qds44amavx7vh0mak0lwz9-libnetfilter_conntrack-1.1.0
installer #   /nix/store/i46n1apl2js6hlbip33abkil0x0xb0a3-libnfnetlink-1.0.2
installer #   /nix/store/887jjhppc6jv1lsgi1gh9m96zpmkccs8-libnftnl-1.2.9
installer #   /nix/store/n5g5s12f1spfzzxqi7jxg5vdcsrj9zh5-libnl-3.11.0
installer #   /nix/store/j1kksd3y1ygk5qb4qqqpjdnxhb0zgv40-libpcap-1.10.5
installer #   /nix/store/9dwvimazrvwf34yijdh8k5mrwc9iv95i-libpipeline-1.5.8
installer #   /nix/store/lhqav1sc1ilv6s4hzg93ifi7ppcvwkpx-libpng-apng-1.6.46
installer #   /nix/store/x50gykay6fi68iyksc94i77dhkxrgl6p-libpsl-0.21.5
installer #   /nix/store/ah3v1r07qcsykblhkwz8wwyam3xd0xnk-libpwquality-1.4.5-lib
installer #   /nix/store/xdwawiknm4v9gl7x9ww18hiqwbbkpg8z-libressl-4.0.0
installer #   /nix/store/46ym6ys8ap8h846ws8k47v26srqfamcm-libressl-4.0.0-nc
installer #   /nix/store/flxzb6wqiil9xapslpg9yi3qnmjpjy2j-libseccomp-2.6.0-lib
installer #   /nix/store/6bgvdravndbvgqsmpi7a8n9zqpyc5a9n-libselinux-3.8.1
installer #   /nix/store/sn2jlh0xk1ir93h55c8g6a4lskbicadc-libsodium-1.0.20
installer #   /nix/store/p9x2whwny1pafs5vw4kpaia5m22l469f-libssh2-1.11.1
installer #   /nix/store/9zmq24yaisbwx21gbb7yynvm7cqxz1lv-libtasn1-4.20.0
installer #   /nix/store/df9bq6sz3ac7h3k58zkbsb8rplq98cnw-libtpms-0.10.0
installer #   /nix/store/bhjqy64nycg23nksnqszjphzzhcrxwrj-libunistring-1.3
installer #   /nix/store/7z90jgi4xqkmkhhf3d3cnvvhvr9ajrqp-liburcu-0.15.2
installer #   /nix/store/n230gdynxw5kxvj87wvkj74pxyx1095c-libuv-1.50.0
installer #   /nix/store/0n7gv2a1akshbjfld2cgdv8giz0fgm2r-libxcb-1.17.0
installer #   /nix/store/mw4czsx4l6njiih1k66ml3cg8rbnxmww-libxcrypt-4.4.38
installer #   /nix/store/lhwx7vs049wfpx8fr9xka4yjz3fpvyqx-libxml2-2.13.8
installer #   /nix/store/xyy7w9iplqj5wg0q9r8ids5xz6nda8nb-libxslt-1.1.43
installer #   /nix/store/7crrkp89fbhc81gdy45i9k8ypzvlqc40-libxslt-1.1.43-bin
installer #   /nix/store/9dmgw90fcwgykbly6ap5bmlywlcs7glr-linux-6.12.29
installer #   /nix/store/pd2bzin60s88yaiydsqy04dg4w17mr9h-linux-headers-6.12.7
installer #   /nix/store/fnyygqinp3v32lw8lwqcvp0qhafp2l7w-linux-headers-static-6.12.7
installer #   /nix/store/zaxjgfz5dbzmgsajxycy084ycd8hk9cg-linux-pam-1.6.1
installer #   /nix/store/kjw7hggfg0cs94qw5l6rvvi93qy6p1yy-linux-pam-1.6.1-man
installer #   /nix/store/j1d3yv2iv9izwc4s6gapx25gyykf3mab-llhttp-9.2.1
installer #   /nix/store/pib4kyqiph4an6s7sjmpdm74m2plk5ch-lndir-1.0.5
installer #   /nix/store/g66jgdh8lbnpb3vgm94ky0rjr5hzbzwb-lowdown-1.3.2-lib
installer #   /nix/store/qkfzmbij16x7gybr84rmysdgdd3kkymq-lvm2-2.03.31
installer #   /nix/store/mkli6b62xf1ks54m6lwv8mhxwy58pz9n-lvm2-2.03.31-bin
installer #   /nix/store/x504lb5zbgqmiidy0wvhm2vasx8dv294-lvm2-2.03.31-lib
installer #   /nix/store/6mkj692z0wlvmp5g922ixakgrf7sz32q-lvm2-2.03.31-man
installer #   /nix/store/5la0kr6s20962mkaadf840j8mgksqc0y-lz4-1.10.0-lib
installer #   /nix/store/fgac8miagzs5zlp6bsxg6d5c2bd7qh78-lzo-2.10
installer #   /nix/store/cnfrm7vbghw44sq4y5m7ibz53fvsjf14-mailcap-2.1.54
installer #   /nix/store/7c3j4daljq6m599k2hamjc61cxbadl31-make-initrd-ng-0.1.0
installer #   /nix/store/ydfivrivwh663gzcv8qqrcy4wh5d0h19-man-db-2.13.0
installer #   /nix/store/hcj3ms243433gqri3j2y51dcss6c0bgl-mdadm-4.3
installer #   /nix/store/p38laif04l4a4q1wz2za09yj6q6lcfjq-mkpasswd-5.6.0
installer #   /nix/store/k186ms71lwjzxlmgcjk48zchiy0jay06-mpdecimal-4.0.0
installer #   /nix/store/ncbnpqaxkwz3qlbcglih80xk8hldd0pg-mpfr-4.2.2
installer #   /nix/store/0jpy5w9ycl0z7978bij907zijkm5gs5y-mtools-4.0.48
installer #   /nix/store/jsdmjlldairvlv9nq1f8n1k7hcmy3h7f-nano-8.4
installer #   /nix/store/dghn4dvkpxjjdcf24q79wyg0ls8mwqbb-ncurses-6.5
installer #   /nix/store/g9cxhjsqr23cpynhc5z65axp9yv2y708-ncurses-6.5-man
installer #   /nix/store/bkncg1wx5x4gwg4hfv695848zf47g6p1-net-tools-2.10
installer #   /nix/store/c7iq5fbczrh7vsij7hifix8lrj5gq5hw-nettle-3.10.1
installer #   /nix/store/4i3nm0qsjvq5fjh7jr7yhrf8cv0p5s4m-nghttp2-1.65.0-lib
installer #   /nix/store/9jv6wfwwllqg954h8imvcw4k9ri8cx0g-nix-2.28.3
installer #   /nix/store/dm920gvmdfj5wdv5imh552jqa1v7rld5-nix-2.28.3-man
installer #   /nix/store/n2fbd7i79dxvyhx17rp2xsp7s8z6vjb6-nix-bash-completions-0.6.8
installer #   /nix/store/nj5988p9l53dcinidzlzp0sn72bdx0qj-nix-info
installer #   /nix/store/n4479w6l6hmxlm6sgjk91xrpmsq9zfb7-nixos-firewall-tool
installer #   /nix/store/88pkndq3azbal67aspbmrdkmjgvrrwmm-nixos-option
installer #   /nix/store/xqfahggyb6jdgbycff96pnbirdy29lz7-npth-1.8
installer #   /nix/store/15hbfwlkcz7qns591gyykbfg70xa0kas-nsncd-1.5.1
installer #   /nix/store/n6ar6j9bcawiimqjzvkh2nwqpy8486s8-nss-cacert-3.111
installer #   /nix/store/akqdzafygqdp5r5r59a4q9g37vcsy5zj-nss-cacert-3.111-p11kit
installer #   /nix/store/9n4l4plk1hm6vmn82gnbz5kpd84fviak-oniguruma-6.9.10-lib
installer #   /nix/store/7542fxzxwlkx13as3r05ydcl9ik84iss-openresolv-3.13.2
installer #   /nix/store/zrxjw1m5w2x689znfkpnkpji2r015cas-openssh-10.0p2
installer #   /nix/store/ffdmy5fhjr6m1gkb8mycyf3swakvygd1-openssl-3.4.1
installer #   /nix/store/cywjrh70j778kkzygjckii1rbqbzmfl9-p11-kit-0.25.5
installer #   /nix/store/34ddx7pmjlkdrqzvyz761vbgl310cvpj-patch-2.7.6
installer #   /nix/store/6xj9pdbzdrfmabq0cq5hcwyilnrkbj09-patchelf-0.15.0
installer #   /nix/store/q1dfvcfp341hbsda801bcja3yy9mpgjr-pcre2-10.44
installer #   /nix/store/8xv3z6x9nvxhpra89zpv84l4rii15rhp-pcsclite-2.3.0-lib
installer #   /nix/store/f2sfssnj0ldm3qb55y7ggd7k8c0w4qcp-perl-5.40.0
installer #   /nix/store/aw22pp4cgkbsssi41bhgs1kwcqdfszlg-perl-5.40.0-man
installer #   /nix/store/f686y7i50f4f6kgd0h4f99zj2mlcnq4k-perl5.40.0-Config-IniFiles-3.000003
installer #   /nix/store/9rvyia8rlrryvaca6j2ljmcngrwfdya6-perl5.40.0-DBD-SQLite-1.74
installer #   /nix/store/c43mr1k7l29xq8jmwzfjrpb8bnsfcr01-perl5.40.0-DBI-1.644
installer #   /nix/store/27ljgk0542n7bxjc18kfx56qaks6k6x8-perl5.40.0-File-Slurp-9999.32
installer #   /nix/store/cyr16jvr42vj670j6q9iva3lffh8rs32-perl5.40.0-IO-Stringy-2.113
installer #   /nix/store/mnln22askrv5zj4pkwkcxpl078gpk8fr-perl5.40.0-JSON-4.10
installer #   /nix/store/k6g9v54gxa383h6qcxgcfya9vzalis33-perl5.40.0-String-ShellQuote-1.04
installer #   /nix/store/3gk4z4gq91avw8gyasf1kjyi4rmy2y11-popt-1.19
installer #   /nix/store/a7kvpf3q89rlw1dg1skmx3pin5bz2cma-procps-4.0.4
installer #   /nix/store/g2gzj6lc1kanicmfgn79plpyka61ls0n-publicsuffix-list-0-unstable-2025-03-12
installer #   /nix/store/rpf3admp58i0lwmsbv0y3dg7l7qqj4a9-python3-3.12.10
installer #   /nix/store/z2h854659s0pc25smlcf11571djx3m5n-python3.12-flit-core-3.12.0
installer #   /nix/store/b719gy0gphahdzbij1f3qsd76dm62kls-python3.12-mypy-1.15.0
installer #   /nix/store/0px9s3mx93nmwili7pzrvjdjfsawxpaw-python3.12-mypy-extensions-1.1.0
installer #   /nix/store/s12xbqdc432pxy4pcx9j7sz6wkm6w1zk-python3.12-typing-extensions-4.13.2
installer #   /nix/store/8a8l593a1x3vbfdwbcz81wfysrih4m94-qrencode-4.1.1
installer #   /nix/store/4972lzn9xkmygad2mhgkpjchi68891cq-rapidcheck-0-unstable-2023-12-14
installer #   /nix/store/qh58zarkrsvspr00n7a33nb73slscy2g-readline-8.2p13
installer #   /nix/store/jklj1xkvrz3w1kn79by3zkx2gfpidbip-rsync-3.4.1
installer #   /nix/store/hb6djgal4sl29sz5246mx88gdxrg5bk9-s2n-tls-1.5.17
installer #   /nix/store/fngc8w1v4rrf692wvchjymc1hqv77z8v-security-wrapper-chsh-aarch64-unknown-linux-musl
installer #   /nix/store/1i9f6crk6i7m1prg60csmxm4g519dvf0-security-wrapper-dbus-daemon-launch-helper-aarch64-unknown-linux-musl
installer #   /nix/store/c4xwmgh5wv7rcmg4kfwb7qrwqaarhvbs-security-wrapper-fusermount-aarch64-unknown-linux-musl
installer #   /nix/store/xyk3qzc25gv9dwxhfglqs5zc2kl0l6xp-security-wrapper-fusermount3-aarch64-unknown-linux-musl
installer #   /nix/store/7wp4i0m84zxdabk9pnhc32s0fx58fzkz-security-wrapper-mount-aarch64-unknown-linux-musl
installer #   /nix/store/j86idv3y5dcmzsh60ai4jwln8w7ccj9q-security-wrapper-newgidmap-aarch64-unknown-linux-musl
installer #   /nix/store/qvh1iilfcg95b84q2sdw5hzkvb8my57f-security-wrapper-newgrp-aarch64-unknown-linux-musl
installer #   /nix/store/01ql0zlr57d2mpxa6nvl6v54k7l1vf0f-security-wrapper-newuidmap-aarch64-unknown-linux-musl
installer #   /nix/store/s7g0m46x9ahy2s3ykb078fc6namkjfbi-security-wrapper-passwd-aarch64-unknown-linux-musl
installer #   /nix/store/zc8paxs9vm271wx55m3xbrvqdlry287l-security-wrapper-sg-aarch64-unknown-linux-musl
installer #   /nix/store/pyi9qrvx6yvmrjrwlj7irp7sh9gp3bmx-security-wrapper-su-aarch64-unknown-linux-musl
installer #   /nix/store/3vv30ngmcqfbxzac805c5idyfg0v1zdq-security-wrapper-sudo-aarch64-unknown-linux-musl
installer #   /nix/store/4n0jgdgl1m7c3x0lwvbd1czkbngsnid1-security-wrapper-sudoedit-aarch64-unknown-linux-musl
installer #   /nix/store/x8ryl8694j78k6j78f5ry8r8nkfxpv8h-security-wrapper-umount-aarch64-unknown-linux-musl
installer #   /nix/store/r9v74l514193mw7lmv1zq1n1b1jqamc1-security-wrapper-unix_chkpwd-aarch64-unknown-linux-musl
installer #   /nix/store/kacsrz930acgbd8l7iz8yllqr2jxs8nc-shadow-4.17.4
installer #   /nix/store/wmmymcy05q8gv4qych24sk3w3v0lb4ny-shadow-4.17.4-man
installer #   /nix/store/l4rl8xp61pbzzx4lcszzfrz6wwv0wbj1-shadow-4.17.4-su
installer #   /nix/store/l4i8gpf1yrznb29jhbcdnqlwz9fnfnbi-shared-mime-info-2.4
installer #   /nix/store/2kg3nlpskj6jrh5rp058s27k95v4fcaq-sound-theme-freedesktop-0.8
installer #   /nix/store/nzzrpcj9r48kq73fwibjxbwpnykrj5rf-sqlite-3.48.0
installer #   /nix/store/gwzsx26sk0hf5pkpxz72p6zzqbwnalrs-stdenv-linux
installer #   /nix/store/nfxjnyx0ih25k3whw0fpc2i1sscvdw7g-strace-6.14
installer #   /nix/store/my670mzcxysg89navw1fvmbaahlmq7q3-strace-6.14-man
installer #   /nix/store/0fq83pya5ca89h4ys9n6p33grq0dn0wp-stub-ld-aarch64-unknown-linux-musl
installer #   /nix/store/1yw2zp594g3fh2lym699g0y3s4axnlxp-sudo-1.9.16p2
installer #   /nix/store/78g159pvjvv6xma7fgwzwf11ffh8qyyc-switch-to-configuration-0.1.0
installer #   /nix/store/wsmiwb2g5jd0b2kcszc6f7bm7jx70hi4-system-sendmail-1.0
installer #   /nix/store/3rp3z9c3clhcq432cgas4apm4abansfh-systemd-257.5
installer #   /nix/store/8mxniy3m3ljrykydqfvahk2pyyk6dix5-systemd-257.5-man
installer #   /nix/store/c23dqbnx4sgwq3w5znad7j327a70rb7j-systemd-minimal-257.5
installer #   /nix/store/xancc242df64ibr96fkp230l02ccwly6-systemd-minimal-libs-257.5
installer #   /nix/store/krmffyadmgk71z0ljlw3y20w0i9kmkkk-tbb-2021.11.0
installer #   /nix/store/g4fivbk7v3vx7x09jxbfwx20xf4av761-tbb-2021.11.0-dev
installer #   /nix/store/9ymdqs6b5zglfxbbwk7ijdmybar9p5x7-tcb-1.2
installer #   /nix/store/45yf2cjqgkvkvycs2dhvzbhvy215hyyl-time-1.9
installer #   /nix/store/8xg2dxcag94i3ridhl3wx660cz5l2i2g-tpm2-tss-4.1.3
installer #   /nix/store/x1fic8wpbpk5f04prm946g6a07g2yxf4-tzdata-2025b
installer #   /nix/store/m08ginv52vadqmsllc0j4hjhvl50kdka-unbound-1.23.0-lib
installer #   /nix/store/3nxj198ny4gm95kcbjb5zwwz6g2nkb93-update-autotools-gnu-config-scripts-hook
installer #   /nix/store/j2h02f7x3ml3frkq32sapc0lr0k32jlz-util-linux-2.41-bin
installer #   /nix/store/hvsd2v1s838pd3hlbsss2lqyajmp592m-util-linux-2.41-lib
installer #   /nix/store/r3sq22m20py585gnqcypshvfnbk0sbvw-util-linux-2.41-login
installer #   /nix/store/1xjqhc66ldyiqalrv6s7l1ms3p3yq04b-util-linux-2.41-man
installer #   /nix/store/jqk2b9f22vcafgdfs0dvndbxdwac1h8y-util-linux-2.41-mount
installer #   /nix/store/lw6phqcr8wki7gdbsigmf8x1lmyj60kp-util-linux-2.41-swap
installer #   /nix/store/ck1i596ilmvlb548nscrgy0fxqydyf08-util-linux-minimal-2.41-bin
installer #   /nix/store/lrxj86wa7r5pycy5shwx0kyzbqpkwqvq-util-linux-minimal-2.41-lib
installer #   /nix/store/4grdg37a577s6r5wpnvlwqf0fv9ymdmd-util-linux-minimal-2.41-login
installer #   /nix/store/d0anx3zz8mc8x10mhb8478rf8namxxvx-util-linux-minimal-2.41-mount
installer #   /nix/store/7vqrdhwg0gz0whgnfjd9ncpf1bhvnhcg-util-linux-minimal-2.41-swap
installer #   /nix/store/az52gc9kzpya5gcrbmwj4dr1gdyn41qj-which-2.23
installer #   /nix/store/8c7rq1bfgvf0ar23vmdmhmwhgsj86d4w-xauth-1.1.4
installer #   /nix/store/1g621zbxzlkf5if6x077q9j0c9gm2kvb-xgcc-14.2.1.20250322-libgcc
installer #   /nix/store/l6hds7r8kadl96r04haxn2xhj694qjmy-xwininfo-1.1.6
installer #   /nix/store/4bz4qd9lardx0fmnc43h3wimsj5bagci-xxHash-0.8.3
installer #   /nix/store/xrin2m03ycdr94zyndma0q5j64kgmjj6-xz-5.8.1
installer #   /nix/store/m5lb5nq2y5qm3hhjvm3xspgpck7zg9x8-xz-5.8.1-bin
installer #   /nix/store/dzr9jsy8a5ymldpirfgqq6msz640fgi1-xz-5.8.1-man
installer #   /nix/store/hiixzjv7rjawcacsldws06gskcpddviq-zlib-1.3.1
installer #   /nix/store/h4gx04h8kdns800llyplcvsm22h4y3fh-zstd-1.5.7
installer #   /nix/store/y4lahbdy3kbimh06nj53f9vrzr9i7b8k-zstd-1.5.7-bin
installer #   /nix/store/qvlv12h8yns11zx2gskfqj64d772qcmn-zstd-1.5.7-man
installer # copying path '/nix/store/vqxxa3fv9ycznypj3q6da9z905w1cjl1-glibc-locales-2.40-66' to 'local'...
installer # copying path '/nix/store/9dmgw90fcwgykbly6ap5bmlywlcs7glr-linux-6.12.29' to 'local'...
installer # copying path '/nix/store/8mxniy3m3ljrykydqfvahk2pyyk6dix5-systemd-257.5-man' to 'local'...
installer # copying path '/nix/store/1xjqhc66ldyiqalrv6s7l1ms3p3yq04b-util-linux-2.41-man' to 'local'...
installer # copying path '/nix/store/8da9y2fdm38av4k081kmhzdajz2pi1bk-attr-2.5.2-man' to 'local'...
installer # copying path '/nix/store/rg8phim3jilwjffkan2y24hzd70h9q8n-dbus-1.14.10-man' to 'local'...
installer # copying path '/nix/store/xm5scn9m7vay28mp8673qdrix801lcf8-gawk-5.3.2-man' to 'local'...
installer # copying path '/nix/store/lv19pdrzcwpxficr786hnvhz3xvzz9ly-kmod-blacklist-31+20240202-2ubuntu8' to 'local'...
installer # copying path '/nix/store/75rm5cbmw9vx3rww6i2c2mbiazgyflia-acl-2.3.2-man' to 'local'...
installer # copying path '/nix/store/fiv4qg6hlq2rw42mgvmgvxf0xqxzm9jy-bzip2-1.0.8-man' to 'local'...
installer # copying path '/nix/store/m3drpz1z0bwhgvl5ykg3af5z4w14x1w9-iptables-1.8.11-man' to 'local'...
installer # copying path '/nix/store/sxymfmyny9j7lpmj00ylznx4r06habjx-e2fsprogs-1.47.2-man' to 'local'...
installer # copying path '/nix/store/qzsh9lhc87i64zlavc2g528mr8a5g1dl-gzip-1.14-man' to 'local'...
installer # copying path '/nix/store/wi3gzl1bfln0qmd9nv6m7xpp7k6ndah5-hicolor-icon-theme-0.18' to 'local'...
installer # copying path '/nix/store/sv8ld1790hffw8j70a1zw3k5l9aji213-iana-etc-20250108' to 'local'...
installer # copying path '/nix/store/83g8mdy735nf01d77nc2pxgzwz977dpf-curl-8.13.0-man' to 'local'...
installer # copying path '/nix/store/dzsm7vcl28apk0h4ycrm16f0m7i81kwa-bash-completion-2.16.0' to 'local'...
installer # copying path '/nix/store/8accbl00aqpq792rcvp4gzs6gwim0c5h-busybox-1.36.1' to 'local'...
installer # copying path '/nix/store/78i97d6r5db10d1myygqwbvhk34clfb8-dejavu-fonts-minimal-2.37' to 'local'...
installer # copying path '/nix/store/jlim5yk7j1ln5r8zd4g3w5avwvn8ds5y-dns-root-data-2025-04-14' to 'local'...
installer # copying path '/nix/store/91c4qyshq4rnr4223nrf0w06i5v9d41y-fc-10-nixos-rendering.conf' to 'local'...
installer # copying path '/nix/store/ss7kvh76hi7z7k8b8g4xarmww41iyn12-fc-52-nixos-default-fonts.conf' to 'local'...
installer # copying path '/nix/store/mb96crrll7xjq3ln64dbabgcsc5cj33v-fc-53-no-bitmaps.conf' to 'local'...
installer # copying path '/nix/store/p0q16r3wpiz8abik8rl48kvl2qs1kcjq-fc-53-nixos-reject-type1.conf' to 'local'...
installer # copying path '/nix/store/s113wd4c5ar6b3igfwb0fh9mr98biidq-gnu-config-2024-01-01' to 'local'...
installer # copying path '/nix/store/cbq7lhd043rwg76bjkxwgx0qixiqbwjw-gcc-14.2.1.20250322-libgcc' to 'local'...
installer # copying path '/nix/store/ssqqihygjbkra4b04rjmi6rp2mklfr6x-find-xml-catalogs-hook' to 'local'...
installer # copying path '/nix/store/5g2y8f5wipjgnj34f2fn2b4kg226fr4p-kmod-debian-aliases.conf-30+20230601-2' to 'local'...
installer # copying path '/nix/store/02pjdr8z1a5cldg2mfy7pk7fpcj56vwd-less-668-man' to 'local'...
installer # copying path '/nix/store/dn93vra47bi7sy50fsv8bngmfpjwprih-libcap-2.75-man' to 'local'...
installer # copying path '/nix/store/bhjqy64nycg23nksnqszjphzzhcrxwrj-libunistring-1.3' to 'local'...
installer # copying path '/nix/store/pd2bzin60s88yaiydsqy04dg4w17mr9h-linux-headers-6.12.7' to 'local'...
installer # copying path '/nix/store/fnyygqinp3v32lw8lwqcvp0qhafp2l7w-linux-headers-static-6.12.7' to 'local'...
installer # copying path '/nix/store/kjw7hggfg0cs94qw5l6rvvi93qy6p1yy-linux-pam-1.6.1-man' to 'local'...
installer # copying path '/nix/store/6mkj692z0wlvmp5g922ixakgrf7sz32q-lvm2-2.03.31-man' to 'local'...
installer # copying path '/nix/store/amgr0d9pr825lgjq9mwhy2jjibkbhvww-fc-cache' to 'local'...
installer # copying path '/nix/store/kkhpm605l6s5gdgyx48idrd4h484r108-fontconfig-2.16.0' to 'local'...
installer # copying path '/nix/store/cnfrm7vbghw44sq4y5m7ibz53fvsjf14-mailcap-2.1.54' to 'local'...
installer # copying path '/nix/store/bzn76sm8pwg5hjnz3zja390bih97a34v-fc-00-nixos-cache.conf' to 'local'...
installer # copying path '/nix/store/g9cxhjsqr23cpynhc5z65axp9yv2y708-ncurses-6.5-man' to 'local'...
installer # copying path '/nix/store/dm920gvmdfj5wdv5imh552jqa1v7rld5-nix-2.28.3-man' to 'local'...
installer # copying path '/nix/store/n2fbd7i79dxvyhx17rp2xsp7s8z6vjb6-nix-bash-completions-0.6.8' to 'local'...
installer # copying path '/nix/store/n6ar6j9bcawiimqjzvkh2nwqpy8486s8-nss-cacert-3.111' to 'local'...
installer # copying path '/nix/store/akqdzafygqdp5r5r59a4q9g37vcsy5zj-nss-cacert-3.111-p11kit' to 'local'...
installer # copying path '/nix/store/z0qkayw4dwfxnmhx38jah23lmc6npwfa-libidn2-2.3.8' to 'local'...
installer # copying path '/nix/store/aw22pp4cgkbsssi41bhgs1kwcqdfszlg-perl-5.40.0-man' to 'local'...
installer # copying path '/nix/store/27ljgk0542n7bxjc18kfx56qaks6k6x8-perl5.40.0-File-Slurp-9999.32' to 'local'...
installer # copying path '/nix/store/cyr16jvr42vj670j6q9iva3lffh8rs32-perl5.40.0-IO-Stringy-2.113' to 'local'...
installer # copying path '/nix/store/mnln22askrv5zj4pkwkcxpl078gpk8fr-perl5.40.0-JSON-4.10' to 'local'...
installer # copying path '/nix/store/g2gzj6lc1kanicmfgn79plpyka61ls0n-publicsuffix-list-0-unstable-2025-03-12' to 'local'...
installer # copying path '/nix/store/2kg3nlpskj6jrh5rp058s27k95v4fcaq-sound-theme-freedesktop-0.8' to 'local'...
installer # copying path '/nix/store/f686y7i50f4f6kgd0h4f99zj2mlcnq4k-perl5.40.0-Config-IniFiles-3.000003' to 'local'...
installer # copying path '/nix/store/my670mzcxysg89navw1fvmbaahlmq7q3-strace-6.14-man' to 'local'...
installer # copying path '/nix/store/0fq83pya5ca89h4ys9n6p33grq0dn0wp-stub-ld-aarch64-unknown-linux-musl' to 'local'...
installer # copying path '/nix/store/himm05l91xzlshz4sy0h4v3q1wngk497-fontconfig-conf' to 'local'...
installer # copying path '/nix/store/x1fic8wpbpk5f04prm946g6a07g2yxf4-tzdata-2025b' to 'local'...
installer # error: hash mismatch importing path '/nix/store/kjw7hggfg0cs94qw5l6rvvi93qy6p1yy-linux-pam-1.6.1-man';
installer #          specified: sha256:0649g4rlx57xjxp37krpy5dx0957dylg12wqhs18csrlbma0zvrf
installer #          got:       sha256:0llv14dw5qfgvvhjc6k11v98g8kia3f27ig1c6q8av2v10j2vwj5
installer # copying path '/nix/store/3nxj198ny4gm95kcbjb5zwwz6g2nkb93-update-autotools-gnu-config-scripts-hook' to 'local'...
installer # error: some substitutes for the outputs of derivation '/nix/store/93lklvdsv8gyssddfv7k8pyz0v4ih87z-linux-pam-1.6.1.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
installer # error: 1 dependencies of derivation '/nix/store/wncb207skfl9i6bi2fwaiw3cccl2431y-chfn.pam.drv' failed to build
installer # copying path '/nix/store/1g621zbxzlkf5if6x077q9j0c9gm2kvb-xgcc-14.2.1.20250322-libgcc' to 'local'...
installer # copying path '/nix/store/qvlv12h8yns11zx2gskfqj64d772qcmn-zstd-1.5.7-man' to 'local'...
installer # error: 1 dependencies of derivation '/nix/store/21x9c842brg96k3d5z28c1ls8wjxzc40-ensure-all-wrappers-paths-exist.drv' failed to build
installer # error: 1 dependencies of derivation '/nix/store/r2d9rarcdx5fq5px3wsr8jd01ljk9gww-system-path.drv' failed to build
installer # error: 1 dependencies of derivation '/nix/store/b9nkn17namhyadx5mrjjgjkly3dyk4am-nixos-system-thatworked-25.11test.drv' failed to build
```
Notably cannot repro such errors when using e.g. `makeDiskImage`, so it very much could be spurious. 🤷‍♀

Nixpkgs rev: 4b4e56e716bcbc0ec342ae39f3f14d585e6b26fa

cc @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408618
