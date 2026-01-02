From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: failed to restart sysinit-reactivation.target
Date: Fri, 02 Jan 2026 14:26:53 +0000
Message-ID: <378535.c3705469284@nixpkgs.nixlore.dev>
In-Reply-To: <378535@nixpkgs.nixlore.dev>
References: <378535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378535#issuecomment-3705469284
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm interesting then.

I'm not sure how to reproduce this tbh, it only happens on one of my machines, which has many different services running.
I stumbled across this discussion: https://discourse.nixos.org/t/failed-to-restart-sysinit-reactivation-target/58634/10
Indeed I have an [NFS mount](https://github.com/diogotcorreia/dotfiles/blob/7699826c2ab23ec75115646caf6bfaa4179db033/hosts/hera/diskstation.nix) on this host (and only this host), but in the same local network via ethernet.
```
dtc in hera /etc/systemd🔒
❯ rg "sysinit-reactivation.target" -L --no-ignore
system/systemd-tmpfiles-resetup.service
3:Before=sysinit-reactivation.target shutdown.target

system/sysinit-reactivation.target.requires/systemd-tmpfiles-resetup.service
3:Before=sysinit-reactivation.target shutdown.target

dtc in hera /etc/systemd🔒
❯ systemctl list-dependencies sysinit-reactivation.target
sysinit-reactivation.target
● └─systemd-tmpfiles-resetup.service
```
Seems like the only service depending on `sysinit-reactivation.target` is `systemd-tmpfiles-resetup.service`, but I checked and it has not restarted since a few days ago either (nixos activation failed last night too).
Same for the NFS automount, it has been mounted since 29th of December.

I have now looked at the complete journal as well and found some more interesting things:

Full log
```
Jan 02 04:18:12 hera systemd[1]: Starting NixOS Upgrade...
Jan 02 04:18:13 hera nixos-upgrade-start[406304]:   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Jan 02 04:18:13 hera nixos-upgrade-start[406304]:                                  Dload  Upload   Total   Spent    Left  Speed
Jan 02 04:18:13 hera nixos-upgrade-start[406304]: [152B blob data]
Jan 02 04:18:13 hera systemd[1]: Starting [systemd-run] /nix/store/r076cy4wfqbvqqi52jliwaniqkf672f0-nixos-system-hera-25.11.20251226.f560cce/bin/switch-to-configuration boot...
Jan 02 04:18:13 hera systemd[1]: Started [systemd-run] /nix/store/r076cy4wfqbvqqi52jliwaniqkf672f0-nixos-system-hera-25.11.20251226.f560cce/bin/switch-to-configuration boot.
Jan 02 04:18:13 hera nixos-upgrade-start[406323]: Installing Lanzaboote to "/boot"...
Jan 02 04:18:13 hera nixos-upgrade-start[406323]: Collecting garbage...
Jan 02 04:18:13 hera nixos-upgrade-start[406323]: Successfully installed Lanzaboote.
Jan 02 04:18:13 hera systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Jan 02 04:18:13 hera systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 41ms CPU time, 6.2M memory peak, 3M read from disk.
Jan 02 04:18:13 hera systemd[1]: Starting [systemd-run] /nix/store/r076cy4wfqbvqqi52jliwaniqkf672f0-nixos-system-hera-25.11.20251226.f560cce/bin/switch-to-configuration switch...
Jan 02 04:18:13 hera systemd[1]: Started [systemd-run] /nix/store/r076cy4wfqbvqqi52jliwaniqkf672f0-nixos-system-hera-25.11.20251226.f560cce/bin/switch-to-configuration switch.
Jan 02 04:18:13 hera nixos-upgrade-start[406336]: Installing Lanzaboote to "/boot"...
Jan 02 04:18:13 hera nixos-upgrade-start[406336]: Collecting garbage...
Jan 02 04:18:13 hera nixos-upgrade-start[406336]: Successfully installed Lanzaboote.
Jan 02 04:18:14 hera nixos[406333]: switching to system configuration /nix/store/r076cy4wfqbvqqi52jliwaniqkf672f0-nixos-system-hera-25.11.20251226.f560cce
Jan 02 04:18:14 hera systemd[1]: Stopped target Local File Systems.
Jan 02 04:18:14 hera systemd[1]: Stopped target Remote File Systems.
Jan 02 04:18:14 hera nixos-upgrade-start[406333]: activating the configuration...
Jan 02 04:18:14 hera nixos-upgrade-start[406374]: [agenix] creating new generation in /run/agenix.d/11
Jan 02 04:18:14 hera nixos-upgrade-start[406374]: [agenix] decrypting secrets...
Jan 02 04:18:14 hera nixos-upgrade-start[406374]: decrypting '/nix/store/njqwabqr0q90n93k1f6wprn4hm3a2xlm-cloudflareToken.age' to '/run/agenix.d/11/acmeCloudflareToken'...
---snip---
Jan 02 04:18:14 hera nixos-upgrade-start[406374]: decrypting '/nix/store/shnpk3qfnw3h2vs6d36ll93zk4arjnnk-wireguardPrivateKey.age' to '/run/agenix.d/11/wireguardPrivateKey'...
Jan 02 04:18:14 hera nixos-upgrade-start[406374]: [agenix] symlinking new secrets to /run/agenix (generation 11)...
Jan 02 04:18:14 hera nixos-upgrade-start[406374]: [agenix] removing old secrets (generation 10)...
Jan 02 04:18:15 hera nixos-upgrade-start[406374]: [agenix] chowning...
Jan 02 04:18:15 hera nixos-upgrade-start[406374]: setting up /etc...
Jan 02 04:18:15 hera polkitd[7956]: Reloading rules
Jan 02 04:18:15 hera polkitd[7956]: Collecting garbage unconditionally...
Jan 02 04:18:15 hera polkitd[7956]: Loading rules from directory /etc/polkit-1/rules.d
Jan 02 04:18:15 hera polkitd[7956]: Loading rules from directory /run/polkit-1/rules.d
Jan 02 04:18:15 hera polkitd[7956]: Error opening rules directory: Error opening directory “/run/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
Jan 02 04:18:15 hera polkitd[7956]: Loading rules from directory /usr/local/share/polkit-1/rules.d
Jan 02 04:18:15 hera polkitd[7956]: Error opening rules directory: Error opening directory “/usr/local/share/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
Jan 02 04:18:15 hera polkitd[7956]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
Jan 02 04:18:15 hera polkitd[7956]: Finished loading, compiling and executing 4 rules
Jan 02 04:18:15 hera polkitd[7956]: Reloading rules
Jan 02 04:18:15 hera polkitd[7956]: Collecting garbage unconditionally...
Jan 02 04:18:15 hera polkitd[7956]: Loading rules from directory /etc/polkit-1/rules.d
Jan 02 04:18:15 hera polkitd[7956]: Loading rules from directory /run/polkit-1/rules.d
Jan 02 04:18:15 hera polkitd[7956]: Error opening rules directory: Error opening directory “/run/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
Jan 02 04:18:15 hera polkitd[7956]: Loading rules from directory /usr/local/share/polkit-1/rules.d
Jan 02 04:18:15 hera polkitd[7956]: Error opening rules directory: Error opening directory “/usr/local/share/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
Jan 02 04:18:15 hera polkitd[7956]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
Jan 02 04:18:15 hera polkitd[7956]: Finished loading, compiling and executing 4 rules
Jan 02 04:18:15 hera systemd[1]: Reload requested from client PID 406333 ('.switch-to-conf') (unit nixos-rebuild-switch-to-configuration.service)...
Jan 02 04:18:15 hera systemd[1]: Reloading...
Jan 02 04:18:16 hera systemd-timesyncd[1583]: Contacted time server [2606:4700:f1::123]:123 (2.nixos.pool.ntp.org).
Jan 02 04:18:16 hera systemd-fstab-generator[407022]: '//192.168.1.4/video' is not a device path, ignoring x-systemd.device-timeout= option.
Jan 02 04:18:25 hera nixos-upgrade-start[406333]: restarting sysinit-reactivation.target
Jan 02 04:18:26 hera systemd-fstab-generator[407022]: '192.168.1.4:/volume1/hera' is not a device path, ignoring x-systemd.device-timeout= option.
Jan 02 04:18:31 hera nebula[2118]: time="2026-01-02T04:18:31Z" level=info msg="Handshake timed out" durationNs=6660965409 handshake="map[stage:1 style:ix_psk0]" initiatorIndex=210484074 localIndex=210484074 remoteIndex=0 udpAddrs="[]" vpnAddrs="[192.168.100.2]"
Jan 02 04:18:35 hera nixos-upgrade-start[406333]: Failed to restart sysinit-reactivation.target: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
Jan 02 04:18:36 hera systemd[1]: Reloading finished in 20693 ms.
Jan 02 04:18:36 hera systemd[1]: Stopped target Reactivate sysinit units.
Jan 02 04:18:36 hera nixos-upgrade-start[406333]: reloading the following units: phpfpm-nextcloud.service
Jan 02 04:18:36 hera systemd[1]: Stopping Reactivate sysinit units...
Jan 02 04:18:36 hera systemd[1]: Reached target Reactivate sysinit units.
Jan 02 04:18:36 hera systemd[1]: Reloading PHP FastCGI Process Manager service for pool nextcloud...
Jan 02 04:18:36 hera systemd-timesyncd[1583]: Contacted time server [2606:4700:f1::123]:123 (2.nixos.pool.ntp.org).
Jan 02 04:18:36 hera php-fpm[255019]: [NOTICE] Reloading in progress ...
Jan 02 04:18:36 hera systemd[1]: Reloaded PHP FastCGI Process Manager service for pool nextcloud.
Jan 02 04:18:36 hera systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
Jan 02 04:18:36 hera systemd[1]: Reached target Local File Systems.
Jan 02 04:18:36 hera php-fpm[255019]: [NOTICE] reloading: execvp("/nix/store/w9fgpmb6ppddsb2wgiy1ar930xkkwd8i-php-with-extensions-8.4.15/bin/php-fpm", {"/nix/store/w9fgpmb6ppddsb2wgiy1ar930xkkwd8i-php-with-extensions-8.4.15/bin/php-fpm", "-y", "/nix/store/mwwa2vyi3yw8kcgy0y1wnjx4wd1y05h3-phpfpm-nextcloud.conf", "-c", "/nix/store/s3lidqlr78hzrf412b6w74f0pci9g6p2-php.ini"})
Jan 02 04:18:36 hera systemd[1]: Reached target Remote File Systems.
Jan 02 04:18:36 hera systemd[1]: Started Enable Kernel Same-Page Merging.
Jan 02 04:18:36 hera systemd[1]: Starting Home Manager environment for dtc...
Jan 02 04:18:36 hera systemd[1]: Import lastlog data into lastlog2 database was skipped because of an unmet condition check (ConditionPathExists=!/var/lib/lastlog/lastlog2.db).
Jan 02 04:18:36 hera systemd[1]: Starting linger-users.service...
Jan 02 04:18:36 hera systemd[1]: Starting nextcloud-setup.service...
Jan 02 04:18:36 hera systemd[1]: Starting nginx-config-reload.service...
Jan 02 04:18:36 hera systemd[1]: enable-ksm.service: Deactivated successfully.
Jan 02 04:18:36 hera systemd[1]: linger-users.service: Deactivated successfully.
Jan 02 04:18:36 hera systemd[1]: Finished linger-users.service.
Jan 02 04:18:36 hera systemd[1]: Kernel Module supporting RPCSEC_GSS was skipped because of an unmet condition check (ConditionPathExists=/etc/krb5.keytab).
Jan 02 04:18:36 hera systemd[1]: RPC security service for NFS client and server was skipped because of an unmet condition check (ConditionPathExists=/etc/krb5.keytab).
Jan 02 04:18:36 hera systemd[1]: RPC security service for NFS client and server was skipped because of an unmet condition check (ConditionPathExists=/etc/krb5.keytab).
Jan 02 04:18:36 hera systemd[1]: Load Kernel Module efi_pstore was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!efi_pstore).
Jan 02 04:18:36 hera systemd[1]: Starting Create SUID/SGID Wrappers...
Jan 02 04:18:36 hera systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
Jan 02 04:18:36 hera systemd[1]: Rebuild Journal Catalog was skipped because of an unmet condition check (ConditionNeedsUpdate=/var).
Jan 02 04:18:36 hera systemd[1]: Save Transient machine-id to Disk was skipped because of an unmet condition check (ConditionFirstBoot=true).
Jan 02 04:18:36 hera systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
Jan 02 04:18:36 hera systemd[1]: Update is Completed was skipped because no trigger condition checks were met.
Jan 02 04:18:36 hera hm-activate-dtc[407062]: Starting Home Manager activation
Jan 02 04:18:36 hera nix-daemon[2029]: accepted connection from pid 407079, user dtc
Jan 02 04:18:37 hera php-fpm[255019]: [02-Jan-2026 04:18:37] NOTICE: systemd watchdog configured to 7.5sec
Jan 02 04:18:37 hera php-fpm[255019]: [NOTICE] using inherited socket fd=7, "/run/phpfpm/nextcloud.sock"
Jan 02 04:18:37 hera php-fpm[255019]: [NOTICE] using inherited socket fd=7, "/run/phpfpm/nextcloud.sock"
Jan 02 04:18:37 hera php-fpm[255019]: [NOTICE] fpm is running, pid 255019
Jan 02 04:18:37 hera php-fpm[255019]: [NOTICE] ready to handle connections
Jan 02 04:18:37 hera php-fpm[255019]: [NOTICE] systemd monitor interval set to 7500ms
Jan 02 04:18:37 hera nix-daemon[2029]: accepted connection from pid 407151, user dtc
Jan 02 04:18:37 hera systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
Jan 02 04:18:37 hera systemd[1]: Finished Create SUID/SGID Wrappers.
Jan 02 04:18:37 hera systemd[1]: Reloading Nginx Web Server...
Jan 02 04:18:37 hera hm-activate-dtc[407062]: Activating checkFilesChanged
Jan 02 04:18:37 hera hm-activate-dtc[407062]: Activating checkLinkTargets
Jan 02 04:18:37 hera systemd-timesyncd[1583]: Contacted time server [2606:4700:f1::123]:123 (2.nixos.pool.ntp.org).
Jan 02 04:18:37 hera systemd-timesyncd[1583]: Contacted time server [2606:4700:f1::123]:123 (2.nixos.pool.ntp.org).
Jan 02 04:18:37 hera hm-activate-dtc[407062]: Activating writeBoundary
Jan 02 04:18:37 hera hm-activate-dtc[407062]: Activating installPackages
Jan 02 04:18:37 hera hm-activate-dtc[407062]: Activating linkGeneration
Jan 02 04:18:37 hera hm-activate-dtc[407062]: Cleaning up orphan links from /home/dtc
Jan 02 04:18:37 hera hm-activate-dtc[407062]: Creating home file links in /home/dtc
Jan 02 04:18:37 hera nginx[407179]: nginx: the configuration file /etc/nginx/nginx.conf syntax is ok
Jan 02 04:18:37 hera nginx[407179]: nginx: configuration file /etc/nginx/nginx.conf test is successful
Jan 02 04:18:37 hera systemd-timesyncd[1583]: Contacted time server [2606:4700:f1::123]:123 (2.nixos.pool.ntp.org).
Jan 02 04:18:37 hera systemd-timesyncd[1583]: Contacted time server [2606:4700:f1::123]:123 (2.nixos.pool.ntp.org).
Jan 02 04:18:37 hera systemd[1]: Reloaded Nginx Web Server.
Jan 02 04:18:37 hera systemd[1]: nginx-config-reload.service: Deactivated successfully.
Jan 02 04:18:37 hera systemd[1]: Finished nginx-config-reload.service.
Jan 02 04:18:37 hera hm-activate-dtc[407062]: Activating onFilesChange
Jan 02 04:18:37 hera hm-activate-dtc[407062]: Activating reloadSystemd
Jan 02 04:18:37 hera hm-activate-dtc[407062]: User systemd daemon not running. Skipping reload.
Jan 02 04:18:37 hera nextcloud-setup-start[407071]: No upgrade required.
Jan 02 04:18:37 hera nextcloud-setup-start[407071]: Note: This command triggers the upgrade actions associated with a new version. The new version's updated source files must be deployed in advance.
Jan 02 04:18:37 hera nextcloud-setup-start[407071]: See the upgrade documentation: https://docs.nextcloud.com/server/32/go.php?to=admin-update for more information.
Jan 02 04:18:37 hera nix-daemon[2029]: accepted connection from pid 407308, user dtc
Jan 02 04:18:37 hera systemd[1]: home-manager-dtc.service: Deactivated successfully.
Jan 02 04:18:37 hera systemd[1]: Finished Home Manager environment for dtc.
Jan 02 04:18:37 hera nextcloud-setup-start[407310]: System config value trusted_domains deleted
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: calendar already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: contacts already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: cookbook already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: cospend already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: deck already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: gpoddersync already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: nextpod already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: notes already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: polls already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: richdocuments already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: tasks already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407323]: twofactor_webauthn already enabled
Jan 02 04:18:38 hera nextcloud-setup-start[407327]: System config value trusted_domains => 0 set to string cloud.diogotc.com
Jan 02 04:18:38 hera systemd[1]: nextcloud-setup.service: Deactivated successfully.
Jan 02 04:18:38 hera systemd[1]: Finished nextcloud-setup.service.
Jan 02 04:18:38 hera systemd[1]: nextcloud-setup.service: Consumed 1.558s CPU time, 51.2M memory peak, 8K read from disk.
Jan 02 04:18:38 hera systemd[1]: Starting nextcloud-config-collabora.service...
Jan 02 04:18:38 hera systemd[1]: Starting nextcloud-update-db.service...
Jan 02 04:18:38 hera systemd[1]: Started nextcloud-update-db.service.
Jan 02 04:18:38 hera systemd[1]: Starting [systemd-run] /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/env NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config /nix/store/w9fgpmb6ppddsb2wgiy1ar930xkkwd8i-php-with-extensions-8.4.15/bin/php occ config:app:set richdocuments wopi_url --value "http://[::1]:9980"...
Jan 02 04:18:38 hera systemd[1]: Started [systemd-run] /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/env NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config /nix/store/w9fgpmb6ppddsb2wgiy1ar930xkkwd8i-php-with-extensions-8.4.15/bin/php occ config:app:set richdocuments wopi_url --value "http://[::1]:9980".
Jan 02 04:18:38 hera nextcloud-config-collabora-start[407337]: Config value were not updated
Jan 02 04:18:38 hera systemd[1]: run-p407337-i407637.service: Deactivated successfully.
Jan 02 04:18:38 hera systemd[1]: Starting [systemd-run] /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/env NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config /nix/store/w9fgpmb6ppddsb2wgiy1ar930xkkwd8i-php-with-extensions-8.4.15/bin/php occ config:app:set richdocuments public_wopi_url --value https://office.diogotc.com...
Jan 02 04:18:38 hera systemd[1]: Started [systemd-run] /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/env NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config /nix/store/w9fgpmb6ppddsb2wgiy1ar930xkkwd8i-php-with-extensions-8.4.15/bin/php occ config:app:set richdocuments public_wopi_url --value https://office.diogotc.com.
Jan 02 04:18:39 hera nextcloud-update-db-start[407346]: Done.
Jan 02 04:18:39 hera nextcloud-config-collabora-start[407352]: Config value were not updated
Jan 02 04:18:39 hera systemd[1]: run-p407352-i407652.service: Deactivated successfully.
Jan 02 04:18:39 hera systemd[1]: Starting [systemd-run] /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/env NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config /nix/store/w9fgpmb6ppddsb2wgiy1ar930xkkwd8i-php-with-extensions-8.4.15/bin/php occ config:app:set richdocuments wopi_allowlist --value 127.0.0.1,::1...
Jan 02 04:18:39 hera systemd[1]: Started [systemd-run] /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/env NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config /nix/store/w9fgpmb6ppddsb2wgiy1ar930xkkwd8i-php-with-extensions-8.4.15/bin/php occ config:app:set richdocuments wopi_allowlist --value 127.0.0.1,::1.
Jan 02 04:18:39 hera nextcloud-config-collabora-start[407365]: Config value were not updated
Jan 02 04:18:39 hera systemd[1]: run-p407365-i407665.service: Deactivated successfully.
Jan 02 04:18:39 hera systemd[1]: Starting [systemd-run] /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/env NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config /nix/store/w9fgpmb6ppddsb2wgiy1ar930xkkwd8i-php-with-extensions-8.4.15/bin/php occ richdocuments:setup...
Jan 02 04:18:39 hera systemd[1]: Started [systemd-run] /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/env NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config /nix/store/w9fgpmb6ppddsb2wgiy1ar930xkkwd8i-php-with-extensions-8.4.15/bin/php occ richdocuments:setup.
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: ✓ Reset callback url autodetect
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: Checking configuration
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: 🛈 Configured WOPI URL: http://[::1]:9980
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: 🛈 Configured public WOPI URL: https://office.diogotc.com
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: 🛈 Configured callback URL:
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]:
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: ✓ Fetched /hosting/discovery endpoint
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: ✓ Valid mimetype response
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: ✓ Valid capabilities entry
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: ✓ Fetched /hosting/capabilities endpoint
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: ✓ Detected WOPI server: Collabora Online Development Edition 24.04.13.2
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]:
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: Collabora URL (used for Nextcloud to contact the Collabora server):
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]:   http://[::1]:9980
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: Collabora public URL (used in the browser to open Collabora):
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]:   https://office.diogotc.com
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]: Callback URL (used by Collabora to connect back to Nextcloud):
Jan 02 04:18:40 hera nextcloud-config-collabora-start[407377]:   autodetected (will use the same URL as your user for browsing Nextcloud)
Jan 02 04:18:40 hera systemd[1]: run-p407377-i407677.service: Deactivated successfully.
Jan 02 04:18:40 hera systemd[1]: run-p407377-i407677.service: Consumed 468ms CPU time, 53.3M memory peak, 168K read from disk, 32.5K incoming IP traffic, 1.1K outgoing IP traffic.
Jan 02 04:18:40 hera systemd[1]: nextcloud-config-collabora.service: Deactivated successfully.
Jan 02 04:18:40 hera systemd[1]: Finished nextcloud-config-collabora.service.
Jan 02 04:18:40 hera nextcloud-update-db-start[407380]: Done.
Jan 02 04:18:40 hera systemd[1]: nextcloud-update-db.service: Deactivated successfully.
Jan 02 04:18:40 hera systemd[1]: nextcloud-update-db.service: Consumed 1.704s CPU time, 54.4M memory peak, 156K read from disk.
Jan 02 04:18:40 hera nixos[406333]: switching to system configuration /nix/store/r076cy4wfqbvqqi52jliwaniqkf672f0-nixos-system-hera-25.11.20251226.f560cce failed (status 4)
Jan 02 04:18:40 hera systemd[1]: nixos-rebuild-switch-to-configuration.service: Main process exited, code=exited, status=4/NOPERMISSION
Jan 02 04:18:40 hera systemd[1]: nixos-rebuild-switch-to-configuration.service: Failed with result 'exit-code'.
Jan 02 04:18:40 hera systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 1.912s CPU time, 17.1M memory peak, 6.8M read from disk.
Jan 02 04:18:40 hera systemd[1]: nixos-upgrade.service: Main process exited, code=exited, status=4/NOPERMISSION
Jan 02 04:18:40 hera systemd[1]: nixos-upgrade.service: Failed with result 'exit-code'.
Jan 02 04:18:40 hera systemd[1]: Failed to start NixOS Upgrade.
Jan 02 04:18:40 hera systemd[1]: nixos-upgrade.service: Consumed 518ms CPU time, 13.5M memory peak, 392K read from disk, 13.9K incoming IP traffic, 8.3K outgoing IP traffic.
```
Most importantly, it seems systemd is taking long to reload, so it only restarts `sysinit-reactivation.target` afterwards:
```
Jan 02 04:18:15 hera systemd[1]: Reload requested from client PID 406333 ('.switch-to-conf') (unit nixos-rebuild-switch-to-configuration.service)...
Jan 02 04:18:15 hera systemd[1]: Reloading...
Jan 02 04:18:16 hera systemd-fstab-generator[407022]: '//192.168.1.4/video' is not a device path, ignoring x-systemd.device-timeout= option.
Jan 02 04:18:25 hera nixos-upgrade-start[406333]: restarting sysinit-reactivation.target
Jan 02 04:18:26 hera systemd-fstab-generator[407022]: '192.168.1.4:/volume1/hera' is not a device path, ignoring x-systemd.device-timeout= option.
Jan 02 04:18:35 hera nixos-upgrade-start[406333]: Failed to restart sysinit-reactivation.target: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
Jan 02 04:18:36 hera systemd[1]: Reloading finished in 20693 ms.
Jan 02 04:18:36 hera systemd[1]: Stopped target Reactivate sysinit units.
```
This indeed happened once when I tried to reload it manually (took 25s), with subsequent attempts being fast (<1s):
```
dtc in hera /etc/systemd🔒
❯ sudo systemctl daemon-reload
[sudo] password for dtc:

dtc in hera /etc/systemd🔒 took 25s
❯ time sudo systemctl daemon-reload
sudo systemctl daemon-reload  0.00s user 0.01s system 1% cpu 0.598 total

dtc in hera /etc/systemd🔒
❯ time sudo systemctl daemon-reload
sudo systemctl daemon-reload  0.00s user 0.01s system 1% cpu 0.609 total
```
Not sure how to debug this.
