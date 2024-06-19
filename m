From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: Introduce IPv6
Date: Wed, 19 Jun 2024 11:54:16 +0000
Message-ID: <319308.c2178509225@nixpkgs.nixlore.dev>
In-Reply-To: <319308@nixpkgs.nixlore.dev>
References: <319308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319308#issuecomment-2178509225
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I checked the [newly failing jobs](https://hydra.nixos.org/eval/1806999#tabs-now-fail) of the related hydra run and pushed fixes to this branch.

Please check the following table for detailed investigation results:

| Investigation Result                | Job       | Finished at                                                     | Package/release name                               | System        |
| ----------------------------------- | --------- | --------------------------------------------------------------- | -------------------------------------------------- | ------------- |
| fails on aarch64 only, cannot check | 263166476 | tests.fcitx5.aarch64-linux                                      | 2d ago vm-test-run-fcitx5                          | aarch64-linux |
| fails on aarch64 only, cannot check | 263166682 | tests.ferm.aarch64-linux                                        | 2d ago vm-test-run-ferm                            | aarch64-linux |
| flaky, mitigated                    | 263165379 | tests.firewall-nftables.aarch64-linux                           | 2d ago vm-test-run-firewall-nftables               | aarch64-linux |
| flaky, mitigated                    | 263166144 | tests.firewall-nftables.x86_64-linux                            | 2d ago vm-test-run-firewall-nftables               | x86_64-linux  |
| not reproducible                    | 263167706 | tests.home-assistant.x86_64-linux                               | 2d ago vm-test-run-home-assistant                  | x86_64-linux  |
| fails on aarch64 only, cannot check | 263167984 | tests.incus-lts.container-systemd-init.aarch64-linux            | 2d ago vm-test-run-container-systemd-init          | aarch64-linux |
| fails on aarch64 only, cannot check | 263164937 | tests.installed-tests.ibus.aarch64-linux                        | 2d ago vm-test-run-ibus-1.5.30                     | aarch64-linux |
| flaky                               | 263167484 | tests.installer-systemd-stage-1.clevisLuksFallback.x86_64-linux | 2d ago vm-test-run-installer-clevis-luks-fallback  | x86_64-linux  |
| fails on aarch64 only, cannot check | 263165543 | tests.iodine.aarch64-linux                                      | 2d ago vm-test-run-iodine                          | aarch64-linux |
| fixed                               | 263169749 | tests.ipv6.aarch64-linux                                        | 2d ago vm-test-run-ipv6                            | aarch64-linux |
| fixed                               | 263165469 | tests.ipv6.x86_64-linux                                         | 2d ago vm-test-run-ipv6                            | x86_64-linux  |
| fixed                               | 263166506 | tests.iscsi-root.x86_64-linux                                   | 2d ago vm-test-run-iscsi                           | x86_64-linux  |
| fixed                               | 263169513 | tests.jool.nat64.aarch64-linux                                  | 2d ago vm-test-run-jool-nat64                      | aarch64-linux |
| fixed                               | 263166388 | tests.jool.nat64.x86_64-linux                                   | 2d ago vm-test-run-jool-nat64                      | x86_64-linux  |
| fails on aarch64 only, cannot check | 263165238 | tests.keymap.colemak.aarch64-linux                              | 2d ago vm-test-run-keymap-colemak                  | aarch64-linux |
| flaky                               | 263165089 | tests.librenms.x86_64-linux                                     | 2d ago vm-test-run-librenms                        | x86_64-linux  |
| not reproducible                    | 263167839 | tests.lightdm.x86_64-linux                                      | 2d ago vm-test-run-lightdm                         | x86_64-linux  |
| unrelated                           | 263168694 | tests.mariadb-galera.mariadb_1011.aarch64-linux                 | 2d ago vm-test-run-mariadb_1011-galera-mariabackup | aarch64-linux |
| unrelated                           | 263166624 | tests.mariadb-galera.mariadb_1011.x86_64-linux                  | 2d ago vm-test-run-mariadb_1011-galera-mariabackup | x86_64-linux  |
| unrelated                           | 263170168 | tests.mariadb-galera.mariadb_105.aarch64-linux                  | 2d ago vm-test-run-mariadb_105-galera-mariabackup  | aarch64-linux |
| unrelated                           | 263167541 | tests.mariadb-galera.mariadb_105.x86_64-linux                   | 2d ago vm-test-run-mariadb_105-galera-mariabackup  | x86_64-linux  |
| unrelated                           | 263166788 | tests.mariadb-galera.mariadb_106.aarch64-linux                  | 2d ago vm-test-run-mariadb_106-galera-mariabackup  | aarch64-linux |
| unrelated                           | 263167782 | tests.mariadb-galera.mariadb_106.x86_64-linux                   | 2d ago vm-test-run-mariadb_106-galera-mariabackup  | x86_64-linux  |
| unrelated                           | 263169668 | tests.mariadb-galera.mariadb_110.aarch64-linux                  | 2d ago vm-test-run-mariadb_110-galera-mariabackup  | aarch64-linux |
| unrelated                           | 263164961 | tests.mariadb-galera.mariadb_110.x86_64-linux                   | 2d ago vm-test-run-mariadb_110-galera-mariabackup  | x86_64-linux  |
| fixed                               | 263167681 | tests.mediatomb.aarch64-linux                                   | 2d ago vm-test-run-medi12atomb                     | aarch64-linux |
| fixed                               | 263168717 | tests.mediatomb.x86_64-linux                                    | 2d ago vm-test-run-mediatomb                       | x86_64-linux  |
| not reproducible                    | 263166740 | tests.musescore.x86_64-linux                                    | 2d ago vm-test-run-musescore                       | x86_64-linux  |
| not reproducible                    | 263168896 | tests.nat.firewall.aarch64-linux                                | 2d ago vm-test-run-natWithFirewall                 | aarch64-linux |
| not reproducible                    | 263169751 | tests.nat.firewall.x86_64-linux                                 | 2d ago vm-test-run-natWithFirewall                 | x86_64-linux  |
| not reproducible                    | 263165365 | tests.nat.nftables.firewall.aarch64-linux                       | 2d ago vm-test-run-natNftablesWithFirewall         | aarch64-linux |
| not reproducible                    | 263169501 | tests.nat.nftables.firewall.x86_64-linux                        | 2d ago vm-test-run-natNftablesWithFirewall         | x86_64-linux  |
| not reproducible                    | 263168752 | tests.nat.nftables.standalone.aarch64-linux                     | 2d ago vm-test-run-natNftablesStandalone           | aarch64-linux |
| not reproducible                    | 263169024 | tests.nat.nftables.standalone.x86_64-linux                      | 2d ago vm-test-run-natNftablesStandalone           | x86_64-linux  |
| fixed                               | 263170439 | tests.nat.standalone.aarch64-linux                              | 2d ago vm-test-run-natStandalone                   | aarch64-linux |
| fixed                               | 263168417 | tests.nat.standalone.x86_64-linux                               | 2d ago vm-test-run-natStandalone                   | x86_64-linux  |
| fixed                               | 263166245 | tests.nvmetcfg.aarch64-linux                                    | 2d ago vm-test-run-nvmetcfg                        | aarch64-linux |
| fixed                               | 263166020 | tests.nvmetcfg.x86_64-linux                                     | 2d ago vm-test-run-nvmetcfg                        | x86_64-linux  |
| not reproducible                    | 263166781 | tests.osquery.x86_64-linux                                      | 2d ago vm-test-run-osquery                         | x86_64-linux  |
| not reproducible                    | 263166511 | tests.qtile.x86_64-linux                                        | 2d ago vm-test-run-qtile                           | x86_64-linux  |
| not reproducible                    | 263168193 | tests.slurm.x86_64-linux                                        | 2d ago vm-test-run-slurm                           | x86_64-linux  |
| fixed, unrelated                    | 263170064 | tests.step-ca.x86_64-linux                                      | 2d ago vm-test-run-step-ca                         | x86_64-linux  |
| fails on aarch64 only, cannot check | 263170315 | tests.systemd-initrd-vconsole.aarch64-linux                     | 2d ago vm-test-run-systemd-initrd-vconsole         | aarch64-linux |
| unrelated                           | 263166286 | tests.tmate-ssh-server.aarch64-linux                            | 2d ago vm-test-run-tmate-ssh-server                | aarch64-linux |
| unrelated                           | 263169688 | tests.tmate-ssh-server.x86_64-linux                             | 2d ago vm-test-run-tmate-ssh-server                | x86_64-linux  |
| unrelated                           | 263166243 | tests.tuxguitar.x86_64-linux                                    | 2d ago vm-test-run-tuxguitar                       | x86_64-linux  |
| not reproducible                    | 263165600 | tests.uptermd.x86_64-linux                                      | 2d ago vm-test-run-uptermd                         | x86_64-linux  |
| fixed                               | 263165627 | tests.vaultwarden.sqlite.x86_64-linux                           | 2d ago vm-test-run-vaultwarden-sqlite              | x86_64-linux  |
| fixed                               | 263169221 | tests.vector.dnstap.x86_64-linux                                | 2d ago vm-test-run-vector-dnstap                   | x86_64-linux  |
| fixed                               | 263168890 | tests.vector.dnstap.aarch64-linux                               | 2d ago vm-test-run-vector-dnstap                   | aarch64-linux |
| not reproducible                    | 263167185 | tests.vsftpd.x86_64-linux                                       | 2d ago vm-test-run-vsftpd                          | x86_64-linux  |

## Explanation of `Investigation Result`

- unrelated: Fails, but seems to be unrelated to the implementation of IPv6
- not reproducible: Works on my machine, probably a flaky test.
- fixed: There is a commit fixing the test
- fixed, unrelated: Like fixed, but the failing test is unrelated to the implementation of IPv6
- flaky: Sometimes, the test succeeds, sometimes it fails.
- flaky, mitigated: Like flaky, but there is a commit mitigating commit.
