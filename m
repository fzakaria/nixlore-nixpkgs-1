From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: fix installed_match regex
Date: Sat, 13 Jul 2024 05:18:34 +0000
Message-ID: <326701.c2226778413@nixpkgs.nixlore.dev>
In-Reply-To: <326701@nixpkgs.nixlore.dev>
References: <326701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326701#issuecomment-2226778413
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified your code as well with:


```
import re

installed_out = """
Available Boot Loaders on ESP:
 ESP: /boot (/dev/disk/by-partuuid/9b39b4c4-c48b-4ebf-bfea-a56b2395b7e0)
File: ├─/EFI/systemd/HashTool.efi
      └─/EFI/systemd/systemd-bootx64.efi (systemd-boot 255.2)
"""
installed_match = re.search(r"^\W+.*/EFI/(?:BOOT|systemd)/.*\.efi \(systemd-boot ([\d.]+[^)]*)\)$",
                            installed_out, re.IGNORECASE | re.MULTILINE)
print(installed_match)

installed_out = """
Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/7ac87866-5a70-4a19-a45d-5c1f02eaa9f2)
         File: ├─/EFI/systemd/systemd-bootx64.efi (systemd-boot 255.6)
               └─/EFI/BOOT/BOOTX64.EFI (systemd-boot 255.6)
"""

installed_match = re.search(r"^\W+.*/EFI/(?:BOOT|systemd)/.*\.efi \(systemd-boot ([\d.]+[^)]*)\)$",
                            installed_out, re.IGNORECASE | re.MULTILINE)
print(installed_match)
```
