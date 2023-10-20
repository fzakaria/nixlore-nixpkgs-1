From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot 2023.10, timeout handling, tests
Date: Fri, 20 Oct 2023 09:33:48 +0000
Message-ID: <261775.c1772399927@nixpkgs.nixlore.dev>
In-Reply-To: <261775@nixpkgs.nixlore.dev>
References: <261775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261775#issuecomment-1772399927
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Integrated and merged changes done by @jmbaur in #258701
- Included patch subject change from 6a12107f231b8936dc9c98a741922a3702015029 and fixed it up to the first commit 3682adabec8ca8f465b20cac54e4e50d99708981, added @jmbaur as Co-author
- Switched from `fetchpatch2` used in 6a12107f231b8936dc9c98a741922a3702015029 to `git format-patch` patch generated from the tree and added as file, changed the commit title prefix `ubootRaspberryPi*` -> `uboot` since it affects all builds

Split the `x86 pxeboot initrd` patch size into separate commit to make it clear why it was added.

Re-tested using `nixos/tests/uboot.nix`

---

It looks like the last patch which fixes RPi4 SD/MMC boot breaks USB boot and the ML discussion is still ongoing. See also https://bugzilla.suse.com/show_bug.cgi?id=1216036#c8
