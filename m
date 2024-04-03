From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use dbus broker per default
Date: Wed, 03 Apr 2024 20:39:45 +0000
Message-ID: <299476.c2035541257@nixpkgs.nixlore.dev>
In-Reply-To: <299476@nixpkgs.nixlore.dev>
References: <299476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299476#issuecomment-2035541257
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 If you think this is a sufficient consensus approach? I see you're contributing a lot to nixpkgs, so I'm assuming you know well what the right approach is. I see @Mic92 suggested a while back (2022) to "[test it sufficiently](https://github.com/NixOS/nixpkgs/pull/122547#issuecomment-1323856744)" before switching to it as a default, it seems to me as well enough time has passed since then.

I think my only possible concern right now is that switching from `dbus` to `dbus-broker` during regular runtime can practically hardlock/crash your system if unlucky. I've been running on NixOS unstable for many years and I barely needed to reboot after running `nixos-rebuild switch --upgrade`, this change will ?certainly? cause that for some others. Is that acceptable, or are there ways to avoid disturbing users too much?

Other observation:

Currently there [is one report with some warning messages](https://discourse.nixos.org/t/would-it-be-feasible-to-make-dbus-broker-the-default-dbus-implementation/41760/15), there are other forums with similar warnings, I think they can be ignored but we should at least make sure to track/cleanup appropriately in the future. I have just spotted those message on one of my systems as well, and just double checked those are only shown when I run `sudo systemctl reload dbus-broker`, with no effect on my system stability.

`sudo systemctl reload dbus-broker`
<pre>
Apr 03 21:30:45 italic systemd[1]: Reloading D-Bus System Message Bus...
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Looking up NSS group entry for 'netdev'...
Apr 03 21:30:45 italic dbus-broker-launch[1630]: NSS returned no entry for 'netdev'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Invalid group-name in /nix/store/jdmbxbg28f5wsnybkbbhc5834i5g5xnn-system-path/share/dbus-1/system.d/avahi-dbus.conf +24: group="netdev"
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Looking up NSS user entry for 'nm-openconnect'...
Apr 03 21:30:45 italic dbus-broker-launch[1630]: NSS returned no entry for 'nm-openconnect'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Invalid user-name in /nix/store/jdmbxbg28f5wsnybkbbhc5834i5g5xnn-system-path/share/dbus-1/system.d/nm-openconnect-service.conf +9: user="nm-openconnect"
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Looking up NSS user entry for 'systemd-timesync'...
Apr 03 21:30:45 italic dbus-broker-launch[1630]: NSS returned no entry for 'systemd-timesync'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Invalid user-name in /nix/store/jdmbxbg28f5wsnybkbbhc5834i5g5xnn-system-path/share/dbus-1/system.d/org.freedesktop.timesync1.conf +16: user="systemd-timesync"
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Invalid user-name in /nix/store/3v8fv7c4i34c08s6419rrxilagrfwhbj-NetworkManager-openconnect-1.2.10/share/dbus-1/system.d/nm-openconnect-service.conf +9: user="nm-openconnect"
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Invalid group-name in /nix/store/7f21i5s1xbjr6yba27zffc8n0m9vywhl-avahi-0.8/share/dbus-1/system.d/avahi-dbus.conf +24: group="netdev"
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.opensuse.CupsPkHelper.Mechanism' in service file '/nix/store/3z9d6iir0ikbgwxm9bzg5cpfd5id6r75-cups-pk-helper-0.2.6/share/dbus-1/system-services/org.opensuse.CupsPkHelper.Mechanism.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.freedesktop.ModemManager1' in service file '/nix/store/r8makyq7kwn9mj3b54bagjcfyghjg9kj-modemmanager-1.22.0/share/dbus-1/system-services/org.freedesktop.ModemManager1.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.freedesktop.nm_dispatcher' in service file '/nix/store/3smcvkky0inrnw2kdsflxh34in0sn2qp-networkmanager-1.46.0/share/dbus-1/system-services/org.freedesktop.nm_dispatcher.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.freedesktop.nm_priv_helper' in service file '/nix/store/3smcvkky0inrnw2kdsflxh34in0sn2qp-networkmanager-1.46.0/share/dbus-1/system-services/org.freedesktop.nm_priv_helper.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'fi.w1.wpa_supplicant1' in service file '/nix/store/8fvfgwjygc3lh5vk9k1d6fsvlgxfidrf-wpa_supplicant-2.10/share/dbus-1/system-services/fi.w1.wpa_supplicant1.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.freedesktop.UPower' in service file '/nix/store/l3x8q51rn5cqcwjvhiixcxm1mlmvplig-upower-1.90.2/share/dbus-1/system-services/org.freedesktop.UPower.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.freedesktop.UDisks2' in service file '/nix/store/4drhcgvfw5ajwy9gy10w2bz8c7n03mfl-udisks-2.10.1/share/dbus-1/system-services/org.freedesktop.UDisks2.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.freedesktop.fwupd' in service file '/nix/store/bac40avv36dinia03mb6a7x1wl7vdjdm-fwupd-1.9.15/share/dbus-1/system-services/org.freedesktop.fwupd.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.bluez.mesh' in service file '/nix/store/3y7sp3w7x3nrj7a98klwsgsv3yrgh7rs-bluez-5.72/share/dbus-1/system-services/org.bluez.mesh.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.bluez' in service file '/nix/store/3y7sp3w7x3nrj7a98klwsgsv3yrgh7rs-bluez-5.72/share/dbus-1/system-services/org.bluez.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.freedesktop.GeoClue2' in service file '/nix/store/yjgcfcc77j4yvvqls3b48kkiyfyahafc-geoclue-2.7.0/share/dbus-1/system-services/org.freedesktop.GeoClue2.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.freedesktop.Flatpak.SystemHelper' in service file '/nix/store/19x41k1lh40nxbacvlk9lrn4q00gbgd7-flatpak-1.14.5/share/dbus-1/system-services/org.freedesktop.Flatpak.SystemHelper.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.freedesktop.Accounts' in service file '/nix/store/zaqxvczv831bl2ngv8g8p7jwxlqxil0i-accountsservice-23.13.9/share/dbus-1/system-services/org.freedesktop.Accounts.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.freedesktop.RealtimeKit1' in service file '/nix/store/xf5k74nwvm9wfrrnamk1xak78hnr0zb0-rtkit-0.13/share/dbus-1/system-services/org.freedesktop.RealtimeKit1.service'
Apr 03 21:30:45 italic dbus-broker-launch[1630]: Ignoring duplicate name 'org.freedesktop.PolicyKit1' in service file '/nix/store/8zp2p97y1qcdg0pv8znfzxyvq2byl20m-polkit-123/share/dbus-1/system-services/org.freedesktop.PolicyKit1.service'
Apr 03 21:30:45 italic systemd[1]: Reloaded D-Bus System Message Bus.
</pre>
