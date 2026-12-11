From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grub2: grub2: stack-based buffer overflow leading to denial of service via crafted luks2 json metadata
Date: Fri, 11 Dec 2026 16:05:11 +0000
Message-ID: <600871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600871
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3961)

## [CVE-2026-13017](https://tracker.security.nixos.org/suggestions/by-id/91711) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-13017))

**6.6 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**Grub2: grub2: stack-based buffer overflow leading to denial of service via crafted luks2 json metadata**
A flaw was found in grub2. The LUKS2 parser accepts keyslots/N/key_size and keyslots/N/area/key_size from on-disk JSON without bounding them to GRUB_CRYPTODISK_MAX_KEYLEN (128). During cryptomount or boot-time unlock, an oversized keyslot key_size can cause a stack buffer overflow in AF_merge() when writing into the fixed candidate_key buffer, and an oversized area.key_size can cause a stack buffer overflow in grub_crypto_pbkdf2(). An attacker with local or physical access who can present crafted LUKS2 metadata can trigger memory corruption and denial of service (failed unlock or boot disruption).

### References

- [RHBZ#2466167](https://bugzilla.redhat.com/show_bug.cgi?id=2466167) (`x_refsource_REDHAT`, `issue-tracking`, `exploit`)
- https://access.redhat.com/security/cve/CVE-2026-13017 (`x_refsource_REDHAT`, `vdb-entry`)
- https://gitlab.freedesktop.org/gnu-grub/grub/-/releases/grub-2.18-rc1
- https://gitlab.freedesktop.org/gnu-grub/grub/-/commit/b95a629d2d664fa80b4986a04d1c85e075547e6d

## Affected packages

- `grub2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+grub2+in%3Atitle))
  - 2.14@master
  - 2.12@release-26.05
  - 2.14@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600871
