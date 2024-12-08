From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: saned network daemon non-functional with USB scanner
Date: Sun, 08 Dec 2024 20:43:45 +0000
Message-ID: <361981.c2526372764@nixpkgs.nixlore.dev>
In-Reply-To: <361981@nixpkgs.nixlore.dev>
References: <361981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361981#issuecomment-2526372764
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thank you for you detailed report.

Current setup works as follows:
- the hwdb file provided by sane backends (/nix/store/5cigs4wr45k0ixi9rj6xf16x1zr7z02w-sane-backends-1.3.1/etc/udev/hwdb.d/20-sane.hwdb ) adds the tag libsane_matched to the device
- this builtin udev rule grants the tag uaccess https://github.com/systemd/systemd/blob/main/rules.d/70-uaccess.rules.in#L20
- this makes systemd or logind run add an ACL on the device file which grants read/write access to the device to any physically logged-in user

This is partially visible on my system by running
- `sudo udevadm test /dev/bus/usb/001/029`  reports the uaccess tag. This command also logs that the hwdb key for this device is `usb:v04A9p1854:TR4500 series`
- `systemd-hwdb query usb:v04A9p1854:TR4500 series` reports that hwdb knows the device as libsane_matched=yes

As a result on my system I get these acls
```
$  getfacl /dev/bus/usb/001/029 
getfacl : suppression du premier « / » des noms de chemins absolus
# file: dev/bus/usb/001/029
# owner: root
# group: lp
user::rw-
user:symphorien:rw-
group::rw-
mask::rw-
other::r--
```

You report that neither the user saned run as and your (presumably non-system, graphically and physically logged-in) user have permission for the scanner.
If this is the case there are two separate problems:
- your scanner did not get the uaccess tag, so your user does not have access to the device
- the user saned runs as is not a normal user and does not benefit from the uaccess mechanism.

#### About the first problem.


Can you confirm that your device does not get the uaccess tag with the udevadmn command I indicated above?
I checked and the output result/etc/udev/hwdb.d/10-sane.hwdb file of sane-backend does contain your scanner. Does
```
systemd-hwdb query usb:v04C5p11A2
```
return a result with libsane_matched=yes ?


#### About the second problem

Indeed one more udev rule would be indicated, and other distros do it. You found it for debian, here is arch for another example https://gitlab.archlinux.org/archlinux/packaging/packages/sane/-/blob/main/66-saned.rules?ref_type=heads 

Before doing such a change I'd like to reproduce you issue on my machine. This will take some time.
