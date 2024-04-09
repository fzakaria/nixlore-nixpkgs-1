From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: OCR tesseract race condition
Date: Tue, 09 Apr 2024 23:20:06 +0000
Message-ID: <302965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302965
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While updating archi #302814 I noticed that the module's tests were stuck indefinitely on https://github.com/NixOS/nixpkgs/blob/ce29021e035ebd280291728d84e54867ad6e919d/nixos/tests/archi.nix#L27 .

At the same time ofborg ran the tests without issues: https://logs.ofborg.org/?key=nixos/nixpkgs.302814&attempt_id=b2802d57-b5bc-48a8-b32b-4ded7f75404a
```
machine # <<< NixOS Stage 2 >>>
machine # 
machine # [    1.833134] EXT4-fs (vda): re-mounted bb5c88e5-8213-417f-ab1c-af5319798052 r/w. Quota mode: none.
machine # [    1.834523] booting system configuration /nix/store/0wzyxzh8p2j1x99ypxrf1vg1vbvq7vap-nixos-system-machine-test
machine # running activation script...
machine # setting up /etc...
machine # starting systemd...
machine # [    2.594255] systemd[1]: Inserted module 'autofs4'
machine # [    2.624181] systemd[1]: systemd 255.4 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
machine # [    2.626349] systemd[1]: Detected virtualization kvm.
machine # [    2.626698] systemd[1]: Detected architecture x86-64.
machine # [    2.628729] systemd[1]: Hostname set to <machine>.
machine # [    2.629296] systemd[1]: Initializing machine ID from random generator.
machine # [    2.944279] systemd[1]: bpf-lsm: LSM BPF program attached
machine # [    3.338615] systemd[1]: Queued start job for default target Graphical Interface.
machine # [    3.354303] systemd[1]: Created slice Slice /system/getty.
machine # [    3.355314] systemd[1]: Created slice Slice /system/modprobe.
machine # [    3.356270] systemd[1]: Created slice User and Session Slice.
machine # [    3.356771] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [    3.357441] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
machine # [    3.358111] systemd[1]: Expecting device /dev/hvc0...
machine # [    3.358478] systemd[1]: Expecting device /dev/ttyS0...
machine # [    3.358846] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
machine # [    3.359392] systemd[1]: Reached target Local Encrypted Volumes.
machine # [    3.359835] systemd[1]: Reached target Containers.
machine # [    3.360246] systemd[1]: Reached target Path Units.
machine # [    3.360599] systemd[1]: Reached target Remote File Systems.
machine # [    3.361005] systemd[1]: Reached target Slice Units.
machine # [    3.361406] systemd[1]: Reached target Swaps.
machine # [    3.364693] systemd[1]: Listening on Process Core Dump Socket.
machine # [    3.365556] systemd[1]: Listening on Journal Socket (/dev/log).
machine # [    3.366161] systemd[1]: Listening on Journal Socket.
machine # [    3.366965] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
machine # [    3.368452] systemd[1]: Listening on udev Control Socket.
machine # [    3.369041] systemd[1]: Listening on udev Kernel Socket.
machine # [    3.374185] systemd[1]: Mounting Huge Pages File System...
machine # [    3.379305] systemd[1]: Mounting POSIX Message Queue File System...
machine # [    3.386183] systemd[1]: Mounting Kernel Debug File System...
machine # [    3.395248] systemd[1]: Starting Create List of Static Device Nodes...
machine # [    3.406205] systemd[1]: Starting Load Kernel Module configfs...
machine # [    3.416236] systemd[1]: Starting Load Kernel Module drm...
machine # [    3.425806] systemd[1]: Starting Load Kernel Module efi_pstore...
machine # [    3.435576] systemd[1]: Starting Load Kernel Module fuse...
machine # [    3.445857] systemd[1]: Starting mount-pstore.service...
machine # [    3.457247] systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [    3.457718] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
machine # [    3.475340] systemd[1]: Starting Journal Service...
machine # [    3.487129] systemd[1]: Starting Load Kernel Modules...
machine # [    3.505546] systemd[1]: Starting Remount Root and Kernel File Systems...
machine # [    3.508649] fuse: init (API version 7.39)
machine # [    3.517715] systemd[1]: Starting Coldplug All udev Devices...
machine # [    3.536971] systemd[1]: Mounted Huge Pages File System.
machine # [    3.547893] systemd[1]: Mounted POSIX Message Queue File System.
machine # [    3.554315] systemd[1]: Mounted Kernel Debug File System.
machine # [    3.562262] systemd[1]: Finished Create List of Static Device Nodes.
machine # [    3.568756] systemd[1]: modprobe@configfs.service: Deactivated successfully.
machine # [    3.576127] systemd[1]: Finished Load Kernel Module configfs.
machine # [    3.576916] systemd[1]: modprobe@drm.service: Deactivated successfully.
machine # [    3.585196] systemd[1]: Finished Load Kernel Module drm.
machine # [    3.585958] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
machine # [    3.591211] systemd-journald[367]: Collecting audit messages is disabled.
machine # [    3.596277] systemd[1]: Finished Load Kernel Module efi_pstore.
machine # [    3.601972] systemd[1]: modprobe@fuse.service: Deactivated successfully.
machine # [    3.606211] EXT4-fs (vda): re-mounted bb5c88e5-8213-417f-ab1c-af5319798052 r/w. Quota mode: none.
machine # [    3.608360] systemd[1]: Finished Load Kernel Module fuse.
machine # [    3.624445] systemd[1]: Finished Remount Root and Kernel File Systems.
machine # [    3.651539] systemd[1]: Mounting FUSE Control File System...
machine # [    3.675197] systemd[1]: Mounting Kernel Configuration File System...
machine # [    3.682918] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
machine # [    3.699262] systemd[1]: Starting Load/Save OS Random Seed...
machine # [    3.720210] tun: Universal TUN/TAP device driver, 1.6
machine # [    3.731803] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
machine # [    3.749546] loop: module loaded
machine # [    3.766817] systemd[1]: Finished Load Kernel Modules.
machine # [    3.707440] systemd-modules-load[368]: Inserted module 'bridge'[    3.781237] systemd[1]: Started Journal Service.
machine # 
machine # [    3.710111] systemd-modules-load[368]: Inserted module 'macvlan'
machine # [    3.710968] systemd-modules-load[368]: Inserted module 'tap'
machine # [    3.713749] systemd-modules-load[368]: Inserted module 'tun'
machine # [    3.717257] systemd-modules-load[368]: Inserted module 'loop'
machine # [    3.739223] systemd[1]: Starting Firewall...
machine # [    3.756884] systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [    3.777138] systemd[1]: Starting Apply Kernel Variables...
machine # [    3.791096] systemd[1]: Mounted FUSE Control File System.
machine # [    3.806119] systemd[1]: Mounted Kernel Configuration File System.
machine # [    3.817253] systemd[1]: Finished Load/Save OS Random Seed.
machine # [    3.875717] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [    3.987478] systemd-journald[367]: Received client request to flush runtime journal.
machine # [    3.991525] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [    3.992302] systemd[1]: Finished Coldplug All udev Devices.
machine # [    3.993850] systemd[1]: Finished Apply Kernel Variables.
machine # [    4.001896] systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [    4.036053] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [    4.036754] systemd[1]: Reached target Preparation for Local File Systems.
machine # [    4.037492] systemd[1]: Reached target Local File Systems.
machine # [    4.039304] systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
machine # [    4.045171] systemd[1]: Starting Create Volatile Files and Directories...
machine # [    4.053768] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [    4.125979] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
machine # [    4.131770] systemd[1]: Finished Create SUID/SGID Wrappers.
machine # [    4.144868] systemd-udevd[481]: Using default interface naming scheme 'v255'.
machine # [    4.168429] systemd[1]: Finished Create Volatile Files and Directories.
machine # [    4.176254] systemd[1]: Starting Rebuild Journal Catalog...
machine # [    4.187208] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
machine # [    4.193176] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine # [    4.223244] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [    4.303198] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine # [    4.316538] systemd[1]: Finished Rebuild Journal Catalog.
machine # [    4.323329] systemd[1]: Starting Update is Completed...
machine # [    4.384773] systemd[1]: Finished Update is Completed.
machine # [    4.401291] systemd-oomd[513]: No swap; memory pressure usage will be degraded
machine # [    4.403950] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
machine # [    4.440947] systemd[1]: Found device /dev/hvc0.
machine # [    4.455852] systemd[1]: Found device /dev/ttyS0.
machine # [    4.505288] (udev-worker)[528]: Network interface NamePolicy= disabled on kernel command line.
machine # [    4.516502] (udev-worker)[530]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [    4.518554] (udev-worker)[530]: Network interface NamePolicy= disabled on kernel command line.
machine # [    4.645110] systemd[1]: Found device Virtio network device.
machine # [    4.742192] mousedev: PS/2 mouse device common for all mice
machine # [    4.789278] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
machine # [    4.802430] ACPI: button: Power Button [PWRF]
machine # [    4.887907] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
machine # [    4.894466] Floppy drive(s): fd0 is 2.88M AMI BIOS
machine # [    4.906629] parport_pc 00:03: reported by Plug and Play ACPI
machine # [    4.913379] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
machine # [    4.916715] FDC 0 is a S82078B
machine # [    4.929671] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
machine # [    4.877179] systemd[1]: Finished Firewall.
machine # [    4.976445] cryptd: max_cpu_qlen set to 1000
machine # [    4.989548] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
machine # [    5.006963] Console: switching to colour dummy device 80x25
machine # [    5.011294] [drm] Found bochs VGA, ID 0xb0c5.
machine # [    5.011599] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
machine # [    5.022880] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
machine # [    5.024005] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
machine # [    5.026673] [drm] Found EDID data blob.
machine # [    5.029193] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
machine # [    5.041111] fbcon: bochs-drmdrmfb (fb0) is primary device
machine # [    5.115582] AVX2 version of gcm_enc/dec engaged.
machine # [    5.115604] AES CTR mode by8 optimization enabled
machine # [    5.152029] ppdev: user-space parallel port driver
machine # [    5.175114] Console: switching to colour frame buffer device 160x50
machine # [    5.479738] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
machine # [    5.073270] systemd[1]: Starting Virtual Console Setup...
machine # [    5.418089] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
machine # [    5.422915] systemd[1]: Stopped Virtual Console Setup.
machine # [    5.428682] systemd[1]: Starting Virtual Console Setup...
machine # [    5.687215] kvm_amd: TSC scaling supported
machine # [    5.687600] kvm_amd: Nested Virtualization enabled
machine # [    5.687934] kvm_amd: Nested Paging enabled
machine # [    5.688533] kvm_amd: Virtual VMLOAD VMSAVE supported
machine # [    5.688937] kvm_amd: Virtual GIF supported
machine # [    5.689247] kvm_amd: LBR virtualization supported
machine # [    5.710177] EDAC MC: Ver: 3.0.0
machine # [    5.730384] 12h4x4ain277sax2n40g80w6r6rfvvrm-mount-pstore.sh[384]: Persistent Storage backend was not registered in time.
machine # [    5.735747] systemd[1]: Finished mount-pstore.service.
machine # [    5.736309] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
machine # [    5.796658] systemd[1]: Finished Virtual Console Setup.
machine # [    5.797320] systemd[1]: Reached target System Initialization.
machine # [    5.798315] systemd[1]: Started logrotate.timer.
machine # [    5.798869] systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [    5.799717] systemd[1]: Reached target Timer Units.
machine # [    5.802239] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [    5.803505] systemd[1]: Listening on Nix Daemon Socket.
machine # [    5.804133] systemd[1]: Reached target Socket Units.
machine # [    5.804823] systemd[1]: Reached target Basic System.
machine # [    5.809353] systemd[1]: Starting Kernel Auditing...
machine # [    5.814081] systemd[1]: Started backdoor.service.
machine # [    5.817980] systemd[1]: Starting DHCP Client...
machine # [    5.822083] systemd[1]: Starting Logrotate configuration check...
machine # [    5.828933] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    5.835228] systemd[1]: Started Reset console on configuration changes.
machine # [    5.842299] systemd[1]: Starting resolvconf update...
machine # [    5.861750] 07k2dwnh5sdnk4ghwznilzrhk7d2w7p3-audit-disable[660]: No rules
machine # [    5.871442] systemd[1]: Starting D-Bus System Message Bus...
machine # connecting to host...
machine # [    5.884979] dhcpcd[655]: dhcpcd-10.0.6 starting
machine # [    5.888575] systemd[1]: Finished Kernel Auditing.
machine # [    5.897665] logrotate[656]: warning: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.
machine # [    5.899895] logrotate[656]: reading config file /nix/store/xj6nblh6ix8i25rfqy0smbm3z3ymn42i-logrotate.conf
machine # [    5.902282] dhcpcd[670]: dev: loaded udev
machine: Guest shell says: b'Spawning backdoor root shell...\n'
machine: connected to guest root shell
machine: (connecting took 6.32 seconds)
(finished: waiting for the VM to finish booting, in 6.44 seconds)
machine # [    5.902781] logrotate[656]: note: 'monthly' overrides previously specified 'weekly'
machine # [    5.906266] logrotate[656]: Reading state from file: /var/lib/logrotate.status
machine # [    5.906905] logrotate[656]: state file /var/lib/logrotate.status does not exist
machine # [    5.907812] logrotate[656]: Allocating hash table for state file, size 64 entries
machine # [    5.910123] logrotate[656]: Handling 2 logs
machine # [    5.910527] logrotate[656]: rotating pattern: "/var/log/btmp"  monthly (1 rotations)
machine # [    5.911493] logrotate[656]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
machine # [    5.914166] logrotate[656]: considering log /var/log/btmp
machine # [    5.914669] logrotate[656]: Creating new state
machine # [    5.916111] logrotate[656]:   Now: 2024-04-09 15:39
machine # [    5.916583] logrotate[656]:   Last rotated at 2024-04-09 15:00
machine # [    5.918124] logrotate[656]:   log does not need rotating (log has already been rotated)
machine # [    5.919257] logrotate[656]: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)
machine # [    5.921287] logrotate[656]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
machine # [    5.922881] logrotate[656]: considering log /var/log/wtmp
machine # [    5.924224] logrotate[656]: Creating new state
machine # [    5.924668] logrotate[656]:   Now: 2024-04-09 15:39
machine # [    5.925177] logrotate[656]:   Last rotated at 2024-04-09 15:00
machine # [    5.925717] logrotate[656]:   log does not need rotating (log has already been rotated)
machine # [    5.935180] systemd[1]: Finished Logrotate configuration check.
machine # [    6.015245] 8021q: 802.1Q VLAN Support v1.8
machine # [    5.970273] nsncd[657]: Apr 09 15:39:04.527 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
machine # [    5.972267] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    5.979378] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    5.980138] systemd[1]: Reached target User and Group Name Lookups.
machine # [    5.992340] systemd[1]: Starting Accounts Service...
machine # [    6.011960] systemd[1]: Starting User Login Management...
machine # [    6.038375] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [    6.099447] dbus-broker-launch[664]: Looking up NSS user entry for 'systemd-timesync'...
machine # [    6.114483] dbus-broker-launch[664]: NSS returned no entry for 'systemd-timesync'
machine # [    6.118098] dbus-broker-launch[664]: Invalid user-name in /nix/store/m4h1bpcqhh3hv1p30fm8wnk455ayl9xj-system-path/share/dbus-1/system.d/org.freedesktop.timesync1.conf +16: user="systemd-timesync"
machine # [    6.146260] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    6.148438] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    6.151852] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    6.153212] systemd[1]: Stopping User and Group Name Lookups...
machine # [    6.153958] dbus-broker-launch[664]: Ignoring duplicate name 'org.freedesktop.Accounts' in service file '/nix/store/371pd4m7h5y93687ifz4mvh3rkb3x72a-accountsservice-23.13.9/share/dbus-1/system-services/org.freedesktop.Accounts.service'
machine # [    6.158274] dbus-broker-launch[664]: Ignoring duplicate name 'org.freedesktop.PolicyKit1' in service file '/nix/store/zrvqzsn2q0101i395igwcxqk9413r0dh-polkit-123/share/dbus-1/system-services/org.freedesktop.PolicyKit1.service'
machine # [    6.162126] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [    6.162752] systemd[1]: Started D-Bus System Message Bus.
machine # [    6.173115] systemd[1]: nscd.service: Deactivated successfully.
machine # [    6.178162] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [    6.229395] dbus-broker-launch[664]: Ready
machine # [    6.229972] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    6.349457] cfg80211: Loading compiled-in X.509 certificates for regulatory database
machine # [    6.277631] systemd[1]: Finished resolvconf update.
machine # [    6.285165] systemd[1]: Reached target Preparation for Network.
machine # [    6.288235] systemd-logind[696]: New seat seat0.
machine # [    6.292317] systemd-logind[696]: Watching system buttons on /dev/input/event2 (Power Button)
machine # [    6.295827] systemd-logind[696]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
machine # [    6.296723] systemd-logind[696]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
machine # [    6.303228] systemd[1]: Starting Address configuration of eth1...
machine # [    6.311624] systemd[1]: Started User Login Management.
machine # [    6.390112] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
machine # [    6.390672] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
machine # [    6.396517] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
machine # [    6.397192] cfg80211: failed to load regulatory.db
machine # [    6.348087] nsncd[733]: Apr 09 15:39:04.902 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
machine # [    6.350648] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    6.353710] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    6.354752] systemd[1]: Reached target User and Group Name Lookups.
machine # [    6.454382] 8021q: adding VLAN 0 to HW filter on device eth1
machine # [    6.392741] network-addresses-eth1-start[738]: adding address 192.168.1.1/24... done
machine # [    6.396813] systemd[1]: Starting Authorization Manager...
machine # [    6.475642] 8021q: adding VLAN 0 to HW filter on device eth0
machine # [    6.404688] dhcpcd[670]: eth0: waiting for carrier
machine # [    6.406485] dhcpcd[670]: eth0: carrier acquired
machine # [    6.415207] systemd[1]: Finished Address configuration of eth1.
machine # [    6.418217] dhcpcd[670]: DUID 00:01:00:01:2d:a8:1d:98:52:54:00:12:34:56
machine # [    6.418954] dhcpcd[670]: eth0: IAID 00:12:34:56
machine # [    6.419566] dhcpcd[670]: eth0: adding address fe80::5054:ff:fe12:3456
machine # [    6.425868] systemd[1]: Starting Networking Setup...
machine # [    6.516663] polkitd[766]: Started polkitd version 123
machine # [    6.525942] polkitd[766]: Loading rules from directory /etc/polkit-1/rules.d
machine # [    6.530452] polkitd[766]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
machine # [    6.537665] polkitd[766]: Finished loading, compiling and executing 3 rules
machine # [    6.540724] systemd[1]: Started Authorization Manager.
machine # [    6.541314] polkitd[766]: Acquired the name org.freedesktop.PolicyKit1 on the system bus
machine # [    6.544452] accounts-daemon[692]: started daemon version 23.13.9
machine # [    6.546179] systemd[1]: Started Accounts Service.
machine # [    6.557149] systemd[1]: Finished Networking Setup.
machine # [    6.561599] systemd[1]: Starting Extra networking commands....
machine # [    6.584555] systemd[1]: Finished Extra networking commands..
machine # [    6.586154] systemd[1]: Reached target Network.
machine # [    6.591942] systemd[1]: Starting Permit User Sessions...
machine # [    6.618146] systemd[1]: Finished Permit User Sessions.
machine # [    6.623488] systemd[1]: Starting Display Manager...
machine # [    6.628745] systemd[1]: Started Getty on tty1.
machine # [    6.630620] systemd[1]: Reached target Login Prompts.
machine # [    6.705962] systemd[1]: Started Display Manager.
machine # [    6.707989] dhcpcd[670]: eth0: soliciting a DHCP lease
machine # [    6.797437] NET: Registered PF_PACKET protocol family
machine # [    6.729630] dhcpcd[670]: eth0: offered 10.0.2.15 from 10.0.2.2
machine # [    6.730557] dhcpcd[670]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [    6.731653] dhcpcd[670]: eth0: adding route to 10.0.2.0/24
machine # [    6.732247] dhcpcd[670]: eth0: adding default route via 10.0.2.2
machine # [    6.815682] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    6.817073] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    6.817700] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    6.819617] systemd[1]: Stopping User and Group Name Lookups...
machine # [    6.821229] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [    6.825901] systemd[1]: nscd.service: Deactivated successfully.
machine # [    6.831148] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [    6.848473] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    6.855445] systemd[1]: Started DHCP Client.
machine # [    6.858757] systemd[1]: Reached target Network is Online.
machine # [    6.886204] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    6.888359] nsncd[899]: Apr 09 15:39:05.445 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 3s }, path: "/var/run/nscd/socket"
machine # [    6.891976] systemd[1]: Reached target Multi-User System.
machine # [    6.893521] systemd[1]: Reached target Graphical Interface.
machine # [    7.004990] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    7.005760] systemd[1]: Reached target User and Group Name Lookups.
machine # [    7.006511] systemd[1]: Startup finished in 2.502s (kernel) + 4.388s (userspace) = 6.891s.
machine # [    7.336993] dhcpcd[670]: eth0: soliciting an IPv6 router
machine # [    7.609546] dhcpcd[670]: eth0: Router Advertisement from fe80::2
machine # [    7.610620] dhcpcd[670]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine # [    7.611506] dhcpcd[670]: eth0: adding route to fec0::/64
machine # [    7.612228] dhcpcd[670]: eth0: adding default route via fe80::2
machine # [    8.014189] lightdm[924]: pam_succeed_if(lightdm-autologin:auth): no condition detected; module succeeded
machine # [    8.043147] lightdm[924]: pam_unix(lightdm-autologin:session): session opened for user root(uid=0) by (uid=0)
machine # [    8.062467] systemd-logind[696]: New session 1 of user root.
machine # [    8.070227] systemd[1]: Created slice Slice /user/0.
machine # [    8.074662] systemd[1]: Starting User Runtime Directory /run/user/0...
machine # [    8.108068] systemd[1]: Finished User Runtime Directory /run/user/0.
machine # [    8.112661] systemd[1]: Starting User Manager for UID 0...
machine # [    8.138079] (systemd)[933]: pam_unix(systemd-user:session): session opened for user root(uid=0) by (uid=0)
machine # [    8.383960] systemd[933]: Queued start job for default target Main User Target.
machine # [    8.388382] systemd[933]: Created slice User Application Slice.
machine # [    8.389931] systemd[933]: Reached target Paths.
machine # [    8.390460] systemd[933]: Reached target Timers.
machine # [    8.391877] systemd[933]: Starting D-Bus User Message Bus Socket...
machine # [    8.427207] systemd[933]: Listening on D-Bus User Message Bus Socket.
machine # [    8.428107] systemd[933]: Reached target Sockets.
machine # [    8.428875] systemd[933]: Reached target Basic System.
machine # [    8.429723] systemd[933]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).
machine # [    8.430842] systemd[933]: Reached target Main User Target.
machine # [    8.431434] systemd[933]: Startup finished in 266ms.
machine # [    8.431959] systemd[1]: Started User Manager for UID 0.
machine # [    8.436059] systemd[1]: Started Session 1 of User root.
machine # [    8.533439] systemd[933]: Reached target Current graphical user session.
machine # [    8.534753] systemd[933]: Reached target Fake graphical-session target for non-systemd-aware sessions.
(finished: waiting for the X11 server, in 9.81 seconds)
subtest: createEmptyModel via CLI
machine: must succeed: Archi -application com.archimatetool.commandline.app -consoleLog -nosplash --createEmptyModel --saveModel smoke.archimate
machine # WARNING: Using incubator modules: jdk.incubator.vector
machine # error: XDG_RUNTIME_DIR is invalid or not set in the environment.
machine # MESA: error: ZINK: failed to choose pdev
machine # glx: failed to create drisw screen
machine # failed to load driver: zink
(finished: must succeed: Archi -application com.archimatetool.commandline.app -consoleLog -nosplash --createEmptyModel --saveModel smoke.archimate, in 8.75 seconds)
machine: must succeed: mkdir -p /tmp/shared/tmp4ue079v8
(finished: must succeed: mkdir -p /tmp/shared/tmp4ue079v8, in 0.02 seconds)
machine: must succeed: cp -r smoke.archimate /tmp/shared/tmp4ue079v8/smoke.archimate
(finished: must succeed: cp -r smoke.archimate /tmp/shared/tmp4ue079v8/smoke.archimate, in 0.02 seconds)
(finished: subtest: createEmptyModel via CLI, in 8.79 seconds)
subtest: UI smoketest
machine: must succeed: DISPLAY=:0 Archi --createEmptyModel >&2 &
(finished: must succeed: DISPLAY=:0 Archi --createEmptyModel >&2 &, in 0.01 seconds)
machine: waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.03 seconds)
machine # WARNING: Using incubator modules: jdk.incubator.vector
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
(finished: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d', in 0.05 seconds)
(finished: waiting for a window to appear, in 1.08 seconds)
machine: waiting for Welcome to Archi to appear on screen
machine # libEGL warning: DRI2: failed to authenticate
machine # error: XDG_RUNTIME_DIR is invalid or not set in the environment.
machine # MESA: error: ZINK: failed to choose pdev
machine # libEGL warning: egl: failed to create dri2 screen
machine # Could not determine the accessibility bus address
machine # [   26.326682] WebKitWebProces[1113]: memfd_create() called without MFD_EXEC or MFD_NOEXEC_SEAL set
machine # [  917.391584] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  917.476881] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  917.479189] systemd[1]: Finished Cleanup of Temporary Directories.
machine # [ 1279.892253] systemd[1]: Started Logrotate Service.
machine # [ 1279.916520] systemd[1]: logrotate.service: Deactivated successfully.
(finished: waiting for Welcome to Archi to appear on screen, in 3546.32 seconds)
machine: making screenshot /nix/store/58591w1cpy89w27pma9yphlpzlli0lg5-vm-test-run-archi/welcome-screen.png
(finished: making screenshot /nix/store/58591w1cpy89w27pma9yphlpzlli0lg5-vm-test-run-archi/welcome-screen.png, in 0.03 seconds)
(finished: subtest: UI smoketest, in 3547.44 seconds)
(finished: run the VM test script, in 3566.04 seconds)
test script finished in 3566.06s
cleanup
kill machine (pid 9)
qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11)
(finished: cleanup, in 0.01 seconds)
kill vlan (pid 7)
/nix/store/2f7pq7cwxqss9gnbcn8lmvlzqjqh9cv5-Archi-5.3.0
/nix/store/58591w1cpy89w27pma9yphlpzlli0lg5-vm-test-run-archi
```
The build is stuck while calling `tesseract` (the OCR tool): https://github.com/NixOS/nixpkgs/blob/ce29021e035ebd280291728d84e54867ad6e919d/nixos/lib/test-driver/test_driver/machine.py#L114

I dumped the preprocessed image and attached it to this issue.
[dump.zip](https://github.com/NixOS/nixpkgs/files/14924680/dump.zip)

The issue is reproducible via each of the following commands:
``` bash
tesseract nixpkgs/result/dump.tiff - -c debug_file=/dev/null --psm 11 --oem 0
tesseract nixpkgs/result/dump.tiff - -c debug_file=/dev/null --psm 11 --oem 1
tesseract nixpkgs/result/dump.tiff - -c debug_file=/dev/null --psm 11 --oem 2
```
The OCR seems to partially work by setting another Page Segmentation Mode:
(it does not recover the full text)
``` bash
tesseract nixpkgs/result/dump.tiff - -c debug_file=/dev/null --psm 3 --oem 0
```
I tried upgrading `tesseract` to `5.3.4`, however it still fails in the same manner.

Potential next steps to resolve this issue:
- compare the working tiff with the not working one
- Dilation and Erosion https://tesseract-ocr.github.io/tessdoc/ImproveQuality
- Using additional/different training data
- escalate this issue to the tesseract issue tracker

However since the test did run on ofborg successfully (and in the past)
and since the `archi` UI might be a weird edge-case,
I decided to document my findings in this issue for future reference.

This journey started at master commit: `4c7d983a3a274dc0dda39c74fcb12e4e7877a8bf`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302965
