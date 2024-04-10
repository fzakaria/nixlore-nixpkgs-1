From: "kreutzi" <kreutzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Wed, 10 Apr 2024 23:29:56 +0000
Message-ID: <303078.c2048597568@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-2048597568
X-GitHub-Login: kreutzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LDprg i investigated more into this and i keep finding weird errors 
this is a portion of the output for journalctl -u dbus-broker
having invalid username for pulse and no entry for nm-openconnect and invalid configs
```
- Boot 515786cc9ee846049e2a3413f71989e1 --
Apr 10 21:42:33 nixos systemd[1]: Starting D-Bus System Message Bus...
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Looking up NSS user entry for 'nm-openconnect'...
Apr 10 21:42:33 nixos dbus-broker-launch[954]: NSS returned no entry for 'nm-openconnect'
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Invalid user-name in /nix/store/khyv34c7rdrw34cfkq44cqlly6gfja3v-system-path/share/dbus-1/system.d/nm-openconnect-service.conf +9: user="nm-openconnect"
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Looking up NSS user entry for 'pulse'...
Apr 10 21:42:33 nixos dbus-broker-launch[954]: NSS returned no entry for 'pulse'
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Invalid user-name in /nix/store/khyv34c7rdrw34cfkq44cqlly6gfja3v-system-path/share/dbus-1/system.d/pulseaudio-system.conf +27: user="pulse"
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Invalid user-name in /nix/store/c469rx36lmx81mgpnhc5wa23pmmr8wcx-NetworkManager-openconnect-1.2.10/share/dbus-1/system.d/nm-openconnect-service.conf +9: user="nm-openconnect"
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.opensuse.CupsPkHelper.Mechanism' in service file '/nix/store/c8s741qsm277h12zmln6qdrcaqf24y1d-cups-pk-helper-0.2.6/share/dbus-1/system-services/org.opensuse.Cu>
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.freedesktop.ModemManager1' in service file '/nix/store/9xjzisxj6qzz537bjw9i5m923cnbvmha-modemmanager-1.22.0/share/dbus-1/system-services/org.freedesktop.ModemM>
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.freedesktop.nm_dispatcher' in service file '/nix/store/p7m9nbg1f13kqvafahpl3q2fbfa3j6hw-networkmanager-1.46.0/share/dbus-1/system-services/org.freedesktop.nm_d>
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.freedesktop.nm_priv_helper' in service file '/nix/store/p7m9nbg1f13kqvafahpl3q2fbfa3j6hw-networkmanager-1.46.0/share/dbus-1/system-services/org.freedesktop.nm_>
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'fi.w1.wpa_supplicant1' in service file '/nix/store/c0cv1yk1gmqwf89sz3y5cahw5v5h6xhz-wpa_supplicant-2.10/share/dbus-1/system-services/fi.w1.wpa_supplicant1.service'
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.freedesktop.UPower' in service file '/nix/store/2lrhi78qfg2036mivcwzy91g1l85jyab-upower-1.90.2/share/dbus-1/system-services/org.freedesktop.UPower.service'
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.freedesktop.UDisks2' in service file '/nix/store/p1kcwvyxwhsb6cl9vz1npgwmaf9l99rq-udisks-2.10.1/share/dbus-1/system-services/org.freedesktop.UDisks2.service'
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'net.hadess.PowerProfiles' in service file '/nix/store/zgzhcpywdy7rfjwi97xrv4mismn2cqsc-power-profiles-daemon-0.20/share/dbus-1/system-services/net.hadess.PowerProf>
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.freedesktop.UPower.PowerProfiles' in service file '/nix/store/zgzhcpywdy7rfjwi97xrv4mismn2cqsc-power-profiles-daemon-0.20/share/dbus-1/system-services/org.free>
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.bluez.mesh' in service file '/nix/store/468hykzb473ascad7pkcdfi6sg2i73kz-bluez-5.72/share/dbus-1/system-services/org.bluez.mesh.service'
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.bluez' in service file '/nix/store/468hykzb473ascad7pkcdfi6sg2i73kz-bluez-5.72/share/dbus-1/system-services/org.bluez.service'
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.freedesktop.Accounts' in service file '/nix/store/371pd4m7h5y93687ifz4mvh3rkb3x72a-accountsservice-23.13.9/share/dbus-1/system-services/org.freedesktop.Account>
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.freedesktop.RealtimeKit1' in service file '/nix/store/w55j5y4wa9dk1sqwh0vziadb0inyxqh2-rtkit-0.13/share/dbus-1/system-services/org.freedesktop.RealtimeKit1.ser>
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ignoring duplicate name 'org.freedesktop.PolicyKit1' in service file '/nix/store/zrvqzsn2q0101i395igwcxqk9413r0dh-polkit-123/share/dbus-1/system-services/org.freedesktop.PolicyKit1.service'
Apr 10 21:42:33 nixos systemd[1]: Started D-Bus System Message Bus.
Apr 10 21:42:33 nixos dbus-broker-launch[954]: Ready
Apr 10 21:45:58 nixos dbus-broker-launch[954]: Activation request for 'org.freedesktop.resolve1' failed: The systemd unit 'dbus-org.freedesktop.resolve1.service' could not be found.

```
