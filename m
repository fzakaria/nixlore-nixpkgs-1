From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub2: use-after-free write in grub2 ipv4 fragment reassembly due to dangling predecessor pointer after free_old_fragments()
Date: Fri, 11 Dec 2026 16:05:57 +0000
Message-ID: <600877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600877
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3967)

## [CVE-2026-113747](https://tracker.security.nixos.org/suggestions/by-id/91825) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113747))

**5.9 MEDIUM** | CVSS:3.1/AV:A/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**Grub2: use-after-free write in grub2 ipv4 fragment reassembly due to dangling predecessor pointer after free_old_fragments()**
A use-after-free write flaw was found in GRUB2's IPv4 fragment reassembly. In grub_net_recv_ip4_packets() (grub-core/net/ip.c), a predecessor list-link pointer is retained across free_old_fragments(), which may free the predecessor reassembly node. Later unlink operations on allocation-failure or reassembly-completion paths write through this dangling pointer, corrupting reassembly state when GRUB processes fragmented IPv4 traffic during network boot.

### References

- [RHBZ#2465248](https://bugzilla.redhat.com/show_bug.cgi?id=2465248) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-113747 (`vdb-entry`, `x_refsource_REDHAT`)
- https://gitlab.freedesktop.org/gnu-grub/grub/-/releases/grub-2.18-rc1
- https://gitlab.freedesktop.org/gnu-grub/grub/-/commit/d59217e51f75283902132cbdd20820a9ae69d021

## Affected packages

- `grub2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+grub2+in%3Atitle))
  - 2.14@master
  - 2.12@release-26.05
  - 2.14@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600877
