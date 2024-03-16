From: "ToppDev" <ToppDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager ensureProfiles not working with many entries during boot
Date: Sat, 16 Mar 2024 15:22:23 +0000
Message-ID: <296450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296450
X-GitHub-Login: ToppDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I added in total 173 profiles to `networking.networkmanager.ensureProfiles.profiles` and now after booting, only around 100 connections are known to `nmcli connection show`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a lot of connections configured over `networking.networkmanager.ensureProfiles.profiles`
2. Reboot

### Expected behavior
All connections are available.

### Additional context

- All 173 connections are available in the folder `/run/NetworkManager/system-connections`
- By manually triggering a `sudo nmcli connection reload` all missing profiles are loaded.
- I noticed that the connections are missing which stand at the end of the script `/nix/store/...-unit-script-NetworkManager-ensure-profiles-start/bin/NetworkManager-ensure-profiles-start`. This I find weird, as at the end of the script stands
    ```bash
    if systemctl is-active --quiet NetworkManager; then
        /nix/store/vmrxihb4jw0hvpr4j5c91zbq0gc25gyx-networkmanager-1.44.2/bin/nmcli connection reload
    fi
    ```
  - `nmcli connection show`

    Output after reboot```
    NAME                                     UUID                                  TYPE      DEVICE
    lo                                       88df63c6-3cdd-4c67-a1be-c8dc28574f15  loopback  lo
    virbr0                                   2e10f80c-c487-4006-adb7-ea3ba74f82b0  bridge    virbr0
    _PIA Albania                             be5047cd-9971-3d94-b80c-90e5b2754c4c  vpn       --
    ...
    _PIA Sri Lanka                           fabe93ca-a4d1-352c-93ab-58cbf5566847  vpn       --
    _PIA Switzerland                         159df2a3-d043-30f4-a19d-6dac9a0b14e9  vpn       --
    _PIA Taiwan                              78682620-86a0-3814-93dd-3bd29df44010  vpn       --
    _PIA Turkey                              26ac5056-fb87-3332-aace-4c4934c9b314  vpn       --
    _PIA UK London                           b638fa7a-620b-3b79-8fd3-9e5499089d98  vpn       --
    _PIA UK Manchester                       b22566ef-9ab0-3653-97f7-018cc2b6d279  vpn       --
    _PIA Ukraine                             b6e3933f-2d16-339d-83c0-c8dd3c7fc154  vpn       --
    _PIA UK Streaming Optimized              5de26375-3fbe-3e02-b344-d430d78ea4ee  vpn       --
    _PIA United Arab Emirates                3b05eaa0-7796-3b83-be28-3031a6277cb9  vpn       --
    Wired connection 1                       b4e51a34-7ffd-32df-9033-b3dd2c4bb006  ethernet  --
    Wired connection 2                       477d66c6-d300-3cf6-9c16-849f370d70f4  ethernet  --
    ```
    Output after 'sudo nmcli connection reload'```
    NAME                                     UUID                                  TYPE      DEVICE
    JARVIS                                   83e44a08-dba4-3b83-b455-18f141de5e82  wifi      wlp9s0
    lo                                       88df63c6-3cdd-4c67-a1be-c8dc28574f15  loopback  lo
    virbr0                                   2e10f80c-c487-4006-adb7-ea3ba74f82b0  bridge    virbr0
    _PIA Albania                             be5047cd-9971-3d94-b80c-90e5b2754c4c  vpn       --
    ...
    _PIA Sri Lanka                           fabe93ca-a4d1-352c-93ab-58cbf5566847  vpn       --
    _PIA Switzerland                         159df2a3-d043-30f4-a19d-6dac9a0b14e9  vpn       --
    _PIA Taiwan                              78682620-86a0-3814-93dd-3bd29df44010  vpn       --
    _PIA Turkey                              26ac5056-fb87-3332-aace-4c4934c9b314  vpn       --
    _PIA UK London                           b638fa7a-620b-3b79-8fd3-9e5499089d98  vpn       --
    _PIA UK Manchester                       b22566ef-9ab0-3653-97f7-018cc2b6d279  vpn       --
    _PIA Ukraine                             b6e3933f-2d16-339d-83c0-c8dd3c7fc154  vpn       --
    _PIA UK Southampton                      36ed7bcf-6425-394b-9026-057e3b8062be  vpn       --
    _PIA UK Streaming Optimized              5de26375-3fbe-3e02-b344-d430d78ea4ee  vpn       --
    _PIA United Arab Emirates                3b05eaa0-7796-3b83-be28-3031a6277cb9  vpn       --
    _PIA Uruguay                             20b8227b-14a7-348b-9c25-cbe86f14ddd0  vpn       --
    _PIA US Alabama                          526e7781-b036-3946-87ab-0b48488614de  vpn       --
    _PIA US Alaska                           62b83dd9-03df-32b6-ace3-52cdc46f44c7  vpn       --
    _PIA US Arkansas                         8eeb20ec-4a7d-3616-9727-85e3771fc7d2  vpn       --
    _PIA US Atlanta                          2675d324-15de-3483-b688-6bf2b56c87c6  vpn       --
    _PIA US Baltimore                        39b89e39-c148-3c0a-9241-bc88b3a84040  vpn       --
    _PIA US California                       91b59afd-e466-3f02-9b2c-0b0aea598bb5  vpn       --
    _PIA US Chicago                          81e8c8e2-f630-3ca1-a8e4-43d9d8a18a68  vpn       --
    _PIA US Connecticut                      9cee868e-b19d-399d-85db-1469456bbe7f  vpn       --
    _PIA US Denver                           774f06b5-0ac0-35a4-ac97-aebf9d481b88  vpn       --
    _PIA US East                             94c6477c-2947-3067-ae9b-ac7e1efdfc6e  vpn       --
    _PIA US East Streaming Optimized         072f6a02-83c4-310c-8b94-2766b74cd6bf  vpn       --
    _PIA US Florida                          76b1f010-0bca-35b4-8658-45d346a6eb15  vpn       --
    _PIA US Honolulu                         f6168bcd-c1c0-3b14-9b49-4d1e8ebdc0d5  vpn       --
    _PIA US Houston                          bc29ba16-71c6-3609-881b-217e55fe7c2b  vpn       --
    _PIA US Idaho                            47654eb2-ca0e-3369-bbcf-18a4c9f80834  vpn       --
    _PIA US Indiana                          b4fcbe54-bb1d-37e5-94e9-256d83732f7e  vpn       --
    _PIA US Iowa                             2bce8740-29f9-37d7-9ee6-564989fb98c5  vpn       --
    _PIA US Kansas                           ac80f984-af75-3214-8bd8-da5fc52f26eb  vpn       --
    _PIA US Kentucky                         9046c361-7e7d-3cc0-b36e-1da076bdffa3  vpn       --
    _PIA US Las Vegas                        341c1ca8-1034-35dd-aaaa-d56efe4833c6  vpn       --
    _PIA US Louisiana                        a5c6eb57-307d-301c-b218-4da465731006  vpn       --
    _PIA US Maine                            bfe49608-ea85-36d5-8e8c-17f699c3841e  vpn       --
    _PIA US Massachusetts                    a7cd39f9-d878-3240-baa1-b770e79391bd  vpn       --
    _PIA US Michigan                         5c72b5b2-0f3c-360d-8298-8fdac734841f  vpn       --
    _PIA US Minnesota                        fd3ce5a9-d0b8-3a8d-b24c-812086b24d58  vpn       --
    _PIA US Mississippi                      8ca285c0-dd99-339b-be37-ec270112f0cb  vpn       --
    _PIA US Missouri                         7acc2297-d069-329b-a6d4-5d81b387dd20  vpn       --
    _PIA US Montana                          17300739-c126-384b-a111-27d69be4ef14  vpn       --
    _PIA US Nebraska                         c74b4b07-fa3d-39bb-9bec-b1f3c1a0af84  vpn       --
    _PIA US New Hampshire                    3ff85031-9066-33e0-b668-99d648a60fa0  vpn       --
    _PIA US New Mexico                       c13ef6e4-bcfb-38a9-8700-0473050f4673  vpn       --
    _PIA US New York                         bb3eca80-0b38-384e-8c83-0e553c0bc589  vpn       --
    _PIA US North Carolina                   554c35e6-cdd0-3586-93a6-02e0c3a964ef  vpn       --
    _PIA US North Dakota                     f0bb8700-f62a-386d-be20-27feb1a9a248  vpn       --
    _PIA US Ohio                             5b5fb8d0-e7e7-3166-955d-aed450a75fcb  vpn       --
    _PIA US Oklahoma                         bbb9e467-7cad-3878-9d44-fad000497797  vpn       --
    _PIA US Oregon                           388fb9bc-87f1-39c8-a990-26b4f11dda78  vpn       --
    _PIA US Pennsylvania                     ae2a5a7c-c7f6-3997-a744-4d2931d5aae5  vpn       --
    _PIA US Rhode Island                     a42da9a0-8b9c-3fdb-a7b4-1339de9bbc25  vpn       --
    _PIA US Salt Lake City                   d4b21ff3-d407-3a61-8d95-26e98dd7520e  vpn       --
    _PIA US Seattle                          338a4e36-6ff6-3ade-9785-430a8e4926d0  vpn       --
    _PIA US Silicon Valley                   31e39dc9-5978-3f13-82c6-809af5a55bc0  vpn       --
    _PIA US South Carolina                   c66accca-6697-36c0-a430-6c7f25fa78b1  vpn       --
    _PIA US South Dakota                     8958167b-5a9c-3cff-ba6c-ce2197ea4a2f  vpn       --
    _PIA US Tennessee                        f256bd53-6535-3c7e-b79f-a9ba4a2bf79c  vpn       --
    _PIA US Texas                            0077bbd2-50c1-3f02-bc13-35d1bc996ce5  vpn       --
    _PIA US Vermont                          ec666fac-89d0-38a3-860c-305c97d43a1f  vpn       --
    _PIA US Virginia                         a06c433a-0b03-38a8-bccf-c3fc27f4db94  vpn       --
    _PIA US Washington DC                    8c585015-a81a-3c5a-823c-6949442e886b  vpn       --
    _PIA US West                             2fcc6960-48da-3229-9f8f-6acda822b515  vpn       --
    _PIA US West Streaming Optimized         c4d5acbf-cc9c-3ee4-a903-db876cbaf2ad  vpn       --
    _PIA US West Virginia                    ab8d838e-2281-3a98-979a-62c63b57012d  vpn       --
    _PIA US Wilmington                       31fd61d9-649d-38d3-8eb2-9768781f7fd9  vpn       --
    _PIA US Wisconsin                        99008049-bc76-3f88-babe-0b98cc6b4dc2  vpn       --
    _PIA US Wyoming                          602b84ff-a26f-3ddc-a78d-93ea66e1a674  vpn       --
    _PIA Venezuela                           66ac5788-6310-3545-b4b0-f594db20193d  vpn       --
    _PIA Vietnam                             b6d1d4de-3e27-3fa2-8ce6-16d8c34949d2  vpn       --
    Wired connection 1                       b4e51a34-7ffd-32df-9033-b3dd2c4bb006  ethernet  --
    Wired connection 2                       477d66c6-d300-3cf6-9c16-849f370d70f4  ethernet  --
    ```
- Suspecting a race condition during boot, here are syslogs of a boot with 173 connections and of of a boot with 4 connections
    173 connections (connections missing)```
    systemd: Mounting /boot...
    systemd: Mounting /mnt/data...
    systemd: Mounted /boot.
    kernel: mt7921e 0000:09:00.0 wlp9s0: renamed from wlan0
    ntfs-3g: Version 2022.10.3 integrated FUSE 28
    ntfs-3g: Mounted /dev/sda1 (Read-Write, label "Daten", NTFS 3.1)
    ntfs-3g: Cmdline options: rw,uuid=1000,gid=100
    ntfs-3g: Mount options: uuid=1000,allow_other,nonempty,relatime,rw,default_permissions,fsname=/dev/sda1,blkdev,blksize=4096
    ntfs-3g: Global ownership and permissions enforced, configuration type 7
    ntfs-3g: Warning : using problematic uid==0 and gid!=0
    systemd: Mounted /mnt/data.
    systemd: Reached target Local File Systems.
    systemd: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
    systemd: Starting Create Volatile Files and Directories...
    systemd: Finished Create Volatile Files and Directories.
    systemd: Rebuild Journal Catalog was skipped because of an unmet condition check (ConditionNeedsUpdate=/var).
    systemd: Starting Userspace Out-Of-Memory (OOM) Killer...
    systemd: Starting Network Time Synchronization...
    systemd: Update is Completed was skipped because no trigger condition checks were met.
    systemd: Starting Record System Boot/Shutdown in UTMP...
    systemd: Finished Record System Boot/Shutdown in UTMP.
    systemd: Started Userspace Out-Of-Memory (OOM) Killer.
    systemd-timesyncd: Disabling NSCD because DNSSEC validation is turned off
    systemd: Started Network Time Synchronization.
    systemd: Reached target System Initialization.
    systemd: Started Discard unused filesystem blocks once a week.
    systemd: Started logrotate.timer.
    systemd: Started nix-gc.timer.
    systemd: Started Daily Cleanup of Temporary Directories.
    systemd: Reached target Timer Units.
    systemd: Listening on CUPS Scheduler.
    systemd: Listening on D-Bus System Message Bus Socket.
    systemd: Listening on libvirt legacy monolithic daemon socket.
    systemd: Listening on libvirt legacy monolithic daemon admin socket.
    systemd: Listening on libvirt legacy monolithic daemon read-only socket.
    systemd: Listening on Nix Daemon Socket.
    systemd: Listening on Virtual machine lock manager socket.
    systemd: Listening on Virtual machine log manager socket.
    systemd: Reached target Socket Units.
    systemd: Reached target Basic System.
    systemd: Starting Network Manager Script Dispatcher Service...
    systemd: Starting Ensure that NetworkManager declarative profiles are created...
    systemd: Starting Kernel Auditing...
    systemd: Starting D-Bus System Message Bus...
    systemd: Starting Home Manager environment for toppdev...
    systemd: Starting Libvirt Virtual Machine Management Daemon - configuration...
    systemd: Starting Logrotate configuration check...
    systemd: Starting Name Service Cache Daemon (nsncd)...
    systemd: Started Reset console on configuration changes.
    pf21pj6mf1c618qgchp09kl3fhyb10zc-audit-disable: No rules
    systemd: Starting resolvconf update...
    systemd: Starting Virtual Machine and Container Registration Service...
    systemd: Finished Kernel Auditing.
    logrotate: warning: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.
    logrotate: reading config file /nix/store/s3r82ibcvw2smrx1sbwwhcvqs6qx7n0p-logrotate.conf
    logrotate: note: 'monthly' overrides previously specified 'weekly'
    logrotate: Reading state from file: /var/lib/logrotate.status
    logrotate: Allocating hash table for state file, size 64 entries
    logrotate: Creating new state
    logrotate: Creating new state
    logrotate: Handling 2 logs
    logrotate: rotating pattern: "/var/log/btmp"  monthly (1 rotations)
    logrotate: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
    logrotate: considering log /var/log/btmp
    logrotate:   Now: 2024-03-16 14:
    logrotate:   Last rotated at 2023-10-22 15:00
    logrotate:   log does not need rotating ('minsize' directive is used and the log size is smaller than the minsize value)
    logrotate: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)
    logrotate: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
    logrotate: considering log /var/log/wtmp
    logrotate:   Now: 2024-03-16 14:
    logrotate:   Last rotated at 2024-02-11 18:00
    logrotate:   log does not need rotating ('minsize' directive is used and the log size is smaller than the minsize value)
    systemd: Finished Logrotate configuration check.
    nsncd: Mar 16 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
    systemd: Started Name Service Cache Daemon (nsncd).
    systemd: Reached target Host and Network Name Lookups.
    systemd: Reached target User and Group Name Lookups.
    systemd: Starting User Login Management...
    hm-activate-toppdev: Starting Home Manager activation
    systemd-journald: /var/log/journal/5a90ea2d424944308e5968070b147613/user-1000.journal: Journal file uses a different sequence number ID, rotating.
    systemd-timesyncd: Network configuration changed, trying to establish connection.
    dbus-daemon: dbus: Unknown username "nm-openconnect" in message bus configuration file
    dbus-daemon: dbus: Unknown username "nm-openconnect" in message bus configuration file
    systemd-timesyncd: Network configuration changed, trying to establish connection.
    systemd: Finished resolvconf update.
    systemd: Reached target Preparation for Network.
    systemd: Starting Networking Setup...
    systemd-logind: New seat seat0.
    systemd-logind: Watching system buttons on ...
    systemd: Started User Login Management.
    systemd: Started D-Bus System Message Bus.
    dbus-daemon: [system] Successfully activated service 'org.freedesktop.systemd1'
    systemd: Starting Network Manager...
    systemd: Started Network Manager Script Dispatcher Service.
    systemd: Started Virtual Machine and Container Registration Service.
    systemd: Finished Networking Setup.
    systemd: Starting Extra networking commands....
    systemd: Finished Extra networking commands..
    dbus-daemon: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service' requested by ':1.6' (uid=0 comm="/nix/store/9prndc4rizidz1igbsp2lwrsrx733j99>
    systemd: Starting Hostname Service...
    systemd-timesyncd: Network configuration changed, trying to establish connection.
    systemd: libvirtd-config.service: Deactivated successfully.
    systemd-timesyncd: Network configuration changed, trying to establish connection.
    systemd: Finished Libvirt Virtual Machine Management Daemon - configuration.
    systemd-timesyncd: Network configuration changed, trying to establish connection.
    systemd: Started Nix Daemon.
    dbus-daemon: [system] Successfully activated service 'org.freedesktop.hostname1'
    systemd: Started Hostname Service.
    nix-daemon: accepted connection from pid, user toppdev (trusted)
    kernel: RTL8226B_RTL8221B 2.5Gbps PHY r8169-0-a00:00: attached PHY driver (mii_bus:phy_addr=r8169-0-a00:00, irq=MAC)
    hm-activate-toppdev: Activating checkFilesChanged
    hm-activate-toppdev: Activating checkLinkTargets
    systemd: NetworkManager-ensure-profiles.service: Deactivated successfully.
    systemd: Finished Ensure that NetworkManager declarative profiles are created.
    kernel: r8169 0000:0a:00.0 enp10s0: Link is Down
    hm-activate-toppdev: Activating writeBoundary
    hm-activate-toppdev: Activating createGpgHomedir
    hm-activate-toppdev: Activating installPackages
    hm-activate-toppdev: replacing old 'home-manager-path'
    hm-activate-toppdev: installing 'home-manager-path'
    nix-daemon: accepted connection from pid, user toppdev (trusted)
    hm-activate-toppdev: Activating dconfSettings
    kernel: Generic FE-GE Realtek PHY r8169-0-700:00: attached PHY driver (mii_bus:phy_addr=r8169-0-700:00, irq=MAC)
    hm-activate-toppdev: dbus-daemon: [session uid=1000] Activating service name='ca.desrt.dconf' requested by ':1.0' (uid=1000 comm="/nix/store/f7zgfsgam3pdny3h1yxrxr36682sxmbv-dconf-" label="kernel")
    hm-activate-toppdev: dbus-daemon: [session uid=1000] Successfully activated service 'ca.desrt.dconf'
    hm-activate-toppdev: Activating linkGeneration
    hm-activate-toppdev: Cleaning up orphan links from /home/toppdev
    hm-activate-toppdev: No change so reusing latest profile generation 1162
    hm-activate-toppdev: Creating home file links in /home/toppdev
    kernel: r8169 0000:07:00.0 enp7s0: Link is Down
    hm-activate-toppdev: Activating importGpgKeys
    hm-activate-toppdev: Activating onFilesChange
    hm-activate-toppdev: Activating reloadSystemd
    hm-activate-toppdev: User systemd daemon not running. Skipping reload.
    hm-activate-toppdev: Activating remminaConfig
    hm-activate-toppdev: Activating updateTmuxPlugins
    hm-activate-toppdev: Activating varietyConfig
    systemd: Finished Home Manager environment for toppdev.
    dbus-daemon: [system] Activating via systemd: service name='fi.w1.wpa_supplicant1' unit='wpa_supplicant.service' requested by ':1.6' (uid=0 comm="/nix/store/9prndc4rizidz1igbsp2lwrsrx733j99-networ" label="kern>
    systemd: Starting WPA supplicant...
    systemd: Started Network Manager.
    systemd: Starting Network Manager Wait Online...
    dbus-daemon: [system] Successfully activated service 'fi.w1.wpa_supplicant1'
    wpa_supplicant: Successfully initialized wpa_supplicant
    systemd: Started WPA supplicant.
    systemd: Reached target Network.
    systemd: Starting CUPS Scheduler...
    systemd: Starting libvirt guests suspend/resume service...
    systemd: Starting libvirt legacy monolithic daemon...
    systemd: Starting Permit User Sessions...
    kernel: NET: Registered PF_PACKET protocol family
    systemd: Finished libvirt guests suspend/resume service.
    systemd: Finished Permit User Sessions.
    systemd: Starting Display Manager...
    systemd: Started Getty on tty1.
    systemd: Reached target Login Prompts.
    systemd: Started Display Manager.
    ```
    4 connections (everything works fine)```
    systemd: Mounting /boot...
    systemd: Mounting /mnt/data...
    systemd: Mounted /boot.
    kernel: mt7921e 0000:09:00.0 wlp9s0: renamed from wlan0
    ntfs-3g: Version 2022.10.3 integrated FUSE 28
    ntfs-3g: Mounted /dev/sda1 (Read-Write, label "Daten", NTFS 3.1)
    ntfs-3g: Cmdline options: rw,uuid=1000,gid=100
    ntfs-3g: Mount options: uuid=1000,allow_other,nonempty,relatime,rw,default_permissions,fsname=/dev/sda1,blkdev,blksize=4096
    ntfs-3g: Global ownership and permissions enforced, configuration type 7
    ntfs-3g: Warning : using problematic uid==0 and gid!=0
    systemd: Mounted /mnt/data.
    systemd: Reached target Local File Systems.
    systemd: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
    systemd: Starting Create Volatile Files and Directories...
    systemd: Finished Create Volatile Files and Directories.
    systemd: Rebuild Journal Catalog was skipped because of an unmet condition check (ConditionNeedsUpdate=/var).
    systemd: Starting Userspace Out-Of-Memory (OOM) Killer...
    systemd: Starting Network Time Synchronization...
    systemd: Update is Completed was skipped because no trigger condition checks were met.
    systemd: Starting Record System Boot/Shutdown in UTMP...
    systemd: Finished Record System Boot/Shutdown in UTMP.
    systemd: Started Userspace Out-Of-Memory (OOM) Killer.
    systemd-timesyncd: Disabling NSCD because DNSSEC validation is turned off
    systemd: Started Network Time Synchronization.
    systemd: Reached target System Initialization.
    systemd: Started Discard unused filesystem blocks once a week.
    systemd: Started logrotate.timer.
    systemd: Started nix-gc.timer.
    systemd: Started Daily Cleanup of Temporary Directories.
    systemd: Reached target Timer Units.
    systemd: Listening on CUPS Scheduler.
    systemd: Listening on D-Bus System Message Bus Socket.
    systemd: Listening on libvirt legacy monolithic daemon socket.
    systemd: Listening on libvirt legacy monolithic daemon admin socket.
    systemd: Listening on libvirt legacy monolithic daemon read-only socket.
    systemd: Listening on Nix Daemon Socket.
    systemd: Listening on Virtual machine lock manager socket.
    systemd: Listening on Virtual machine log manager socket.
    systemd: Reached target Socket Units.
    systemd: Reached target Basic System.
    systemd: Starting Network Manager Script Dispatcher Service...
    systemd: Starting Ensure that NetworkManager declarative profiles are created...
    systemd: Starting Kernel Auditing...
    systemd: Starting D-Bus System Message Bus...
    systemd: Starting Home Manager environment for toppdev...
    systemd: Starting Libvirt Virtual Machine Management Daemon - configuration...
    systemd: Starting Logrotate configuration check...
    systemd: Starting Name Service Cache Daemon (nsncd)...
    systemd: Started Reset console on configuration changes.
    pf21pj6mf1c618qgchp09kl3fhyb10zc-audit-disable: No rules
    systemd: Starting resolvconf update...
    systemd: Starting Virtual Machine and Container Registration Service...
    systemd: Finished Kernel Auditing.
    logrotate: warning: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.
    logrotate: reading config file /nix/store/s3r82ibcvw2smrx1sbwwhcvqs6qx7n0p-logrotate.conf
    logrotate: note: 'monthly' overrides previously specified 'weekly'
    logrotate: Reading state from file: /var/lib/logrotate.status
    logrotate: Allocating hash table for state file, size 64 entries
    logrotate: Creating new state
    logrotate: Creating new state
    logrotate: Handling 2 logs
    logrotate: rotating pattern: "/var/log/btmp"  monthly (1 rotations)
    logrotate: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
    logrotate: considering log /var/log/btmp
    logrotate:   Now: 2024-03-16 14:
    logrotate:   Last rotated at 2023-10-22 15:00
    logrotate:   log does not need rotating ('minsize' directive is used and the log size is smaller than the minsize value)
    logrotate: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)
    logrotate: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
    logrotate: considering log /var/log/wtmp
    logrotate:   Now: 2024-03-16 14:
    logrotate:   Last rotated at 2024-02-11 18:00
    logrotate:   log does not need rotating ('minsize' directive is used and the log size is smaller than the minsize value)
    systemd: Finished Logrotate configuration check.
    nsncd: Mar 16 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
    systemd: Started Name Service Cache Daemon (nsncd).
    systemd: Reached target Host and Network Name Lookups.
    systemd: Reached target User and Group Name Lookups.
    hm-activate-toppdev: Starting Home Manager activation
    systemd-journald: /var/log/journal/5a90ea2d424944308e5968070b147613/user-1000.journal: Journal file uses a different sequence number ID, rotating.
    dbus-daemon: dbus: Unknown username "nm-openconnect" in message bus configuration file
    dbus-daemon: dbus: Unknown username "nm-openconnect" in message bus configuration file
    systemd: Starting User Login Management...
    systemd: NetworkManager-ensure-profiles.service: Deactivated successfully.
    systemd: Finished Ensure that NetworkManager declarative profiles are created.
    systemd-timesyncd: Network configuration changed, trying to establish connection.
    systemd-timesyncd: Network configuration changed, trying to establish connection.
    systemd: Finished resolvconf update.
    systemd: Reached target Preparation for Network.
    systemd: Starting Networking Setup...
    systemd-logind: New seat seat0.
    systemd-logind: Watching system buttons on ...
    systemd: Started User Login Management.
    systemd: Started D-Bus System Message Bus.
    dbus-daemon: [system] Successfully activated service 'org.freedesktop.systemd1'
    systemd: Starting Network Manager...
    systemd: Started Virtual Machine and Container Registration Service.
    systemd: Finished Networking Setup.
    systemd: Started Network Manager Script Dispatcher Service.
    systemd: Starting Extra networking commands....
    systemd: Finished Extra networking commands..
    dbus-daemon: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service' requested by ':1.6' (uid=0 comm="/nix/store/9prndc4rizidz1igbsp2lwrsrx733j99>
    systemd: Starting Hostname Service...
    systemd-timesyncd: Network configuration changed, trying to establish connection.
    systemd: libvirtd-config.service: Deactivated successfully.
    systemd: Finished Libvirt Virtual Machine Management Daemon - configuration.
    systemd-timesyncd: Network configuration changed, trying to establish connection.
    systemd: Started Nix Daemon.
    systemd-timesyncd: Network configuration changed, trying to establish connection.
    nix-daemon: accepted connection from pid, user toppdev (trusted)
    dbus-daemon: [system] Successfully activated service 'org.freedesktop.hostname1'
    systemd: Started Hostname Service.
    kernel: RTL8226B_RTL8221B 2.5Gbps PHY r8169-0-a00:00: attached PHY driver (mii_bus:phy_addr=r8169-0-a00:00, irq=MAC)
    hm-activate-toppdev: Activating checkFilesChanged
    hm-activate-toppdev: Activating checkLinkTargets
    kernel: r8169 0000:0a:00.0 enp10s0: Link is Down
    hm-activate-toppdev: Activating writeBoundary
    hm-activate-toppdev: Activating createGpgHomedir
    hm-activate-toppdev: Activating installPackages
    hm-activate-toppdev: replacing old 'home-manager-path'
    hm-activate-toppdev: installing 'home-manager-path'
    nix-daemon: accepted connection from pid, user toppdev (trusted)
    hm-activate-toppdev: Activating dconfSettings
    kernel: Generic FE-GE Realtek PHY r8169-0-700:00: attached PHY driver (mii_bus:phy_addr=r8169-0-700:00, irq=MAC)
    hm-activate-toppdev: dbus-daemon: [session uid=1000] Activating service name='ca.desrt.dconf' requested by ':1.0' (uid=1000 comm="/nix/store/f7zgfsgam3pdny3h1yxrxr36682sxmbv-dconf-" label="kernel")
    hm-activate-toppdev: dbus-daemon: [session uid=1000] Successfully activated service 'ca.desrt.dconf'
    hm-activate-toppdev: Activating linkGeneration
    hm-activate-toppdev: Cleaning up orphan links from /home/toppdev
    hm-activate-toppdev: No change so reusing latest profile generation 1162
    hm-activate-toppdev: Creating home file links in /home/toppdev
    kernel: r8169 0000:07:00.0 enp7s0: Link is Down
    hm-activate-toppdev: Activating importGpgKeys
    hm-activate-toppdev: Activating onFilesChange
    hm-activate-toppdev: Activating reloadSystemd
    hm-activate-toppdev: User systemd daemon not running. Skipping reload.
    hm-activate-toppdev: Activating remminaConfig
    hm-activate-toppdev: Activating updateTmuxPlugins
    hm-activate-toppdev: Activating varietyConfig
    systemd: Finished Home Manager environment for toppdev.
    dbus-daemon: [system] Activating via systemd: service name='fi.w1.wpa_supplicant1' unit='wpa_supplicant.service' requested by ':1.6' (uid=0 comm="/nix/store/9prndc4rizidz1igbsp2lwrsrx733j99-networ" label="kern>
    systemd: Starting WPA supplicant...
    systemd: Started Network Manager.
    systemd: Starting Network Manager Wait Online...
    dbus-daemon: [system] Successfully activated service 'fi.w1.wpa_supplicant1'
    wpa_supplicant: Successfully initialized wpa_supplicant
    systemd: Started WPA supplicant.
    systemd: Reached target Network.
    systemd: Starting CUPS Scheduler...
    systemd: Starting libvirt guests suspend/resume service...
    systemd: Starting libvirt legacy monolithic daemon...
    systemd: Starting Permit User Sessions...
    kernel: NET: Registered PF_PACKET protocol family
    systemd: Finished libvirt guests suspend/resume service.
    systemd: Finished Permit User Sessions.
    systemd: Starting Display Manager...
    systemd: Started Getty on tty1.
    systemd: Reached target Login Prompts.
    systemd: Started Display Manager.
    ```
    Meld difference of the logs
![image](https://github.com/NixOS/nixpkgs/assets/17766093/cb4dc2c2-6579-41fd-ae4c-30460872e308)

### Notify maintainers

Official maintainers in the meta: teams.freedesktop.members
From git blame: @Janik-Haag

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0, NixOS, 24.05 (Uakari), 24.05.20240314.d691274`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/9mf8fkjw3vw1gm4s6j5fqlwrv5wf2knf-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296450
