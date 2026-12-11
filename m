From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub2: grub2: heap out-of-bounds in luks1 af split-key decrypt when keysize*stripes is not sector-aligned
Date: Fri, 11 Dec 2026 13:58:53 +0000
Message-ID: <600818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600818
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3947)

## [CVE-2026-115872](https://tracker.security.nixos.org/suggestions/by-id/91407) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115872))

**4.9 MEDIUM** | CVSS:3.1/AV:P/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Physical (P)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Physical (P)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**Grub2: grub2: heap out-of-bounds in luks1 af split-key decrypt when keysize*stripes is not sector-aligned**
A heap out-of-bounds read/write flaw was found in GRUB2's LUKS1 key recovery. luks_recover_key() allocates an anti-forensic split-key buffer of exactly keysize * stripes bytes, then decrypts it in place with grub_cryptodisk_decrypt(), which always processes whole 512-byte sectors. When keysize * stripes is not a multiple of the sector size, the final decrypt iteration accesses memory beyond the allocated buffer before key verification. An attacker who can present a crafted LUKS1 header to GRUB (for example via untrusted boot media or cryptomount) can trigger this condition, leading to a denial of service or potential memory corruption in the pre-boot environment.

### References

- [RHBZ#2560164](https://bugzilla.redhat.com/show_bug.cgi?id=2560164) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-115872 (`vdb-entry`, `x_refsource_REDHAT`)
- https://gitlab.freedesktop.org/gnu-grub/grub/-/releases/grub-2.18-rc1
- https://gitlab.freedesktop.org/gnu-grub/grub/-/commit/aa9864b055af69be1510373a9cb6451b3954b1e6

## Affected packages

- `grub2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+grub2+in%3Atitle))
  - 2.14@master
  - 2.12@release-26.05
  - 2.14@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600818
