From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Fri, 06 Sep 2024 16:55:27 +0000
Message-ID: <340136.c2334459969@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2334459969
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw the error `Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp 192.168.1.4:443: connect: connection refused` while running the acme NixOS tests, not sure what to do with that. Log below.

 `nix-build -A nixosTests.acme` output
```log
...
subtest: Check account hashing compatibility with pre-24.05 settings
webserver: must succeed: rm -rf /var/lib/acme/.lego/accounts/*
(finished: must succeed: rm -rf /var/lib/acme/.lego/accounts/*, in 0.04 seconds)
webserver # stopping the following units: [  416.352081] nixos[7049]: switching to system configuration /nix/store/f0rwd6sn6n54gpb95q02cbbq75h2xyhn-nixos-system-webserver-test
webserver # acme-account-d590213ed52603e9128d.target, acme-example.test.timer, acme-finished-example.test.target, acme-finished-httpd-dns.example.test.target, acme-finished-httpd-http.example.test.target, acme-fixperms.service, acme-httpd-dns.example.test.timer, acme-httpd-http.example.test.timer, httpd.service, systemd-tmpfiles-resetup.service, test-renew-httpd.target
webserver # [  416.358732] systemd[1]: acme-httpd-dns.example.test.timer: Deactivated successfully.
webserver # [  416.360637] systemd[1]: Stopped Renew ACME Certificate for httpd-dns.example.test.
webserver # [  416.362111] systemd[1]: Stopped target acme-finished-example.test.target.
webserver # [  416.364438] systemd[1]: Stopped target Reactivate sysinit units.
webserver # [  416.366216] systemd[1]: systemd-tmpfiles-resetup.service: Deactivated successfully.
webserver # [  416.367187] systemd[1]: Stopped Re-setup tmpfiles on a system that is already running..
webserver # [  416.369216] systemd[1]: run-credentials-systemd\x2dtmpfiles\x2dresetup.service.mount: Deactivated successfully.
webserver # [  416.372638] systemd[1]: Stopped target acme-account-d590213ed52603e9128d.target.
webserver # [  416.376560] systemd[1]: Stopped target acme-finished-httpd-dns.example.test.target.
webserver # [  416.379499] systemd[1]: Stopping Apache HTTPD...
webserver # [  416.381274] systemd[1]: Stopped target Remote File Systems.
webserver # [  416.384070] systemd[1]: Stopped target acme-finished-httpd-http.example.test.target.
webserver # [  416.386173] systemd[1]: acme-example.test.timer: Deactivated successfully.
webserver # [  416.387903] systemd[1]: Stopped Renew ACME Certificate for example.test.
webserver # [  416.390074] systemd[1]: acme-httpd-http.example.test.timer: Deactivated successfully.
webserver # [  416.391380] systemd[1]: Stopped Renew ACME Certificate for httpd-http.example.test.
webserver # [  416.394913] systemd[1]: Stopped target Local File Systems.
webserver # [  416.397638] systemd[1]: acme-fixperms.service: Deactivated successfully.
webserver # [  416.398541] systemd[1]: Stopped Fix owner and group of all ACME certificates.
webserver # [  416.405094] systemd[1]: Stopped target test-renew-httpd.target.
webserver # [  416.483942] systemd[1]: httpd.service: Deactivated successfully.
webserver # [  416.488366] systemd[1]: Stopped Apache HTTPD.
webserver # [  416.489245] systemd[1]: httpd.service: Consumed 238ms CPU time, 15.2M memory peak, 3.8K incoming IP traffic, 6.4K outgoing IP traffic.
webserver # activating the configuration...
webserver # removing group ‘wwwrun’
webserver # removing user ‘wwwrun’
webserver # removing obsolete symlink ‘/etc/httpd/httpd.conf’...
webserver # [  416.841478] systemd[1]: Reload requested from client PID 7049 ('.switch-to-conf') (unit backdoor.service)...
webserver # [  416.842736] systemd[1]: Reloading...
webserver # [  417.337875] systemd[1]: Reloading finished in 493 ms.
webserver # restarting sysinit-reactivation.target
webserver # [  417.362665] systemd[1]: Starting Re-setup tmpfiles on a system that is already running....
webserver # [  417.473428] systemd[1]: Finished Re-setup tmpfiles on a system that is already running..
webserver # [  417.475740] systemd[1]: Reached target Reactivate sysinit units.
webserver # reloading the following units: dbus.service
webserver # [  417.481218] systemd[1]: Reloading D-Bus System Message Bus...
webserver # [  417.502419] dbus-daemon[650]: Unknown username "systemd-timesync" in message bus configuration file
webserver # [  417.519278] dbus-daemon[650]: [system] Reloaded configuration
webserver # [  417.520238] dbus-send[7115]: method return time=1725641407.234364 sender=org.freedesktop.DBus -> destination=:1.28 serial=3 reply_serial=2
webserver # [  417.525466] dbus-daemon[650]: Unknown username "systemd-timesync" in message bus configuration file
webserver # [  417.542755] dbus-daemon[650]: [system] Reloaded configuration
webserver # [  417.544067] systemd[1]: Reloaded D-Bus System Message Bus.
webserver # starting the following units: acme-fixperms.service, systemd-tmpfiles-resetup.service
webserver # [  417.549775] systemd[1]: Reached target Remote File Systems.
webserver # [  417.560763] systemd[1]: Starting Fix owner and group of all ACME certificates...
webserver # [  417.562193] systemd[1]: Generate self-signed certificate authority was skipped because of an unmet condition check (ConditionPathExists=!/var/lib/acme/.minica/key.pem).
webserver # [  417.569732] systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
webserver # [  417.576452] systemd[1]: Starting Load Kernel Module efi_pstore...
webserver # [  417.582618] systemd[1]: Starting Create SUID/SGID Wrappers...
webserver # [  417.583869] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
webserver # [  417.585950] systemd[1]: Reached target Local File Systems.
webserver # [  417.587308] systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
webserver # [  417.589027] systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
webserver # [  417.597464] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
webserver # [  417.635995] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
webserver # [  417.640709] systemd[1]: Finished Load Kernel Module efi_pstore.
webserver # [  417.645727] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
webserver # [  417.675485] systemd[1]: Finished Fix owner and group of all ACME certificates.
webserver # [  417.909085] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
webserver # [  417.910432] systemd[1]: Finished Create SUID/SGID Wrappers.
webserver # [  417.914622] systemd[1]: Started Renew ACME Certificate for http.example.test.
webserver # [  417.915621] systemd[1]: Generate self-signed certificate for http.example.test was skipped because of an unmet condition check (ConditionPathExists=!/var/lib/acme/http.example.test/key.pem).
webserver # [  417.919638] systemd[1]: Starting Renew ACME certificate for http.example.test...
webserver # [  417.967923] acme-http.example.test-start[7195]: Waiting to acquire lock /run/acme/1.lock
webserver # [  417.971353] acme-http.example.test-start[7195]: Acquired lock /run/acme/1.lock
webserver # [  417.972305] acme-http.example.test-start[7195]: + set -euo pipefail
webserver # [  417.973076] acme-http.example.test-start[7195]: + echo 78c80081fedd8a7ae50d
webserver # [  417.973904] acme-http.example.test-start[7195]: + cmp -s domainhash.txt certificates/domainhash.txt
webserver # [  417.977936] acme-http.example.test-start[7195]: + lego --accept-tos --path . -d http.example.test --email hostmaster@example.test --key-type ec256 --http --http.port :80 run
webserver # [  418.010330] acme-http.example.test-start[7198]: 2024/09/06 16:50:07 No key found for account hostmaster@example.test. Generating a P256 key.
webserver # [  418.011983] acme-http.example.test-start[7198]: 2024/09/06 16:50:07 Saved key to accounts/acme-v02.api.letsencrypt.org/hostmaster@example.test/keys/hostmaster@example.test.key
webserver # [  418.017216] acme-http.example.test-start[7198]: 2024/09/06 16:50:07 Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp 192.168.1.4:443: connect: connection refused
webserver # [  418.022460] acme-http.example.test-start[7195]: + echo Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Selfsigned certs are in place and dependant services will still start.
webserver # [  418.024547] acme-http.example.test-start[7195]: Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Selfsigned certs are in place and dependant services will still start.
webserver # [  418.026510] acme-http.example.test-start[7195]: + exit 10
webserver # [  418.028532] systemd[1]: acme-http.example.test.service: Main process exited, code=exited, status=10/n/a
webserver # [  418.029943] systemd[1]: acme-http.example.test.service: Failed with result 'exit-code'.
webserver # [  418.032243] systemd[1]: Failed to start Renew ACME certificate for http.example.test.
webserver # [  418.033355] systemd[1]: Dependency failed for acme-finished-http.example.test.target.
webserver # [  418.034511] systemd[1]: acme-finished-http.example.test.target: Job acme-finished-http.example.test.target/start failed with result 'dependency'.
webserver # [  418.036569] systemd[1]: acme-http.example.test.service: Consumed 62ms CPU time, 10.4M memory peak, 444B incoming IP traffic, 230B outgoing IP traffic.
webserver # the following new units were started: acme-http.example.test.timer
webserver # warning: the following units failed: acme-http.example.test.service
webserver # [  418.387356] nixos[7049]: switching to system configuration /nix/store/f0rwd6sn6n54gpb95q02cbbq75h2xyhn-nixos-system-webserver-test failed (status 4)
webserver: waiting for unit acme-finished-http.example.test.target
webserver: must succeed: ls /var/lib/acme/.lego/accounts/
(finished: must succeed: ls /var/lib/acme/.lego/accounts/, in 0.02 seconds)
Account hash: 1ccf607d9aa280e9af00

(finished: subtest: Check account hashing compatibility with pre-24.05 settings, in 2.72 seconds)
(finished: run the VM test script, in 419.85 seconds)
test script finished in 420.01s
cleanup
kill machine (pid 10)
qemu-kvm: terminating on signal 15 from pid 7 (/nix/store/pgb120fb7srbh418v4i2a70aq1w9dawd-python3-3.12.5/bin/python3.12)
kill machine (pid 31)
qemu-kvm: terminating on signal 15 from pid 7 (/nix/store/pgb120fb7srbh418v4i2a70aq1w9dawd-python3-3.12.5/bin/python3.12)
kill machine (pid 52)
qemu-kvm: terminating on signal 15 from pid 7 (/nix/store/pgb120fb7srbh418v4i2a70aq1w9dawd-python3-3.12.5/bin/python3.12)
kill machine (pid 73)
qemu-kvm: terminating on signal 15 from pid 7 (/nix/store/pgb120fb7srbh418v4i2a70aq1w9dawd-python3-3.12.5/bin/python3.12)
(finished: cleanup, in 0.03 seconds)
kill vlan (pid 8)
/nix/store/dgjdjjsfis71h6385d815b18dhsya7ym-vm-test-run-acme
```
