From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/iso-minimal: timestamps on empty files
Date: Sat, 28 Oct 2023 06:40:33 +0000
Message-ID: <263898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263898
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The iso-minimal squashfs contains a number of empty files:

```
bn8y1ibzcvbqbl7d43zszl180ghy4rsn-lingering-users
31cmbwil5awd20rvcbb13nps9mrw6gmj-etc-netgroup
6cn8wcl7c850rfs52sw2598c2qhh1njc-mdadm.conf
```

... which when built on Hydra have timestamp `Jan  1  1980`, but when built locally here have timestamp `Jan  1  1970`. Also the permissions are 644 instead of 444. 

This reminds of https://github.com/NixOS/nixpkgs/issues/125380#issuecomment-853836315

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263898
