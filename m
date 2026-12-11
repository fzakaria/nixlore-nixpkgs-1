From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unbounded retention of out-of-order TCP segments in GRUB2 leads to pre-OS denial of service
Date: Fri, 11 Dec 2026 16:05:08 +0000
Message-ID: <600870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600870
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3960)

## [CVE-2026-103945](https://tracker.security.nixos.org/suggestions/by-id/91709) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-103945))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Unbounded retention of out-of-order TCP segments in GRUB2 leads to pre-OS denial of service**
A flaw was found in the TCP implementation of GNU GRUB2 (grub-core/net/tcp.c). Incoming TCP segments with sequence numbers beyond the next expected byte are stored in a per-socket priority queue with no limit on segment count or retained bytes, and without duplicate detection. A malicious or compromised server, or an attacker able to inject packets into the TCP connection, can send large numbers of out-of-order or duplicate segments while withholding the segment needed to advance reassembly. This causes unbounded growth of the bootloader heap and 'out of memory' errors. When GRUB2 fetches files over TCP, for example during HTTP network boot, the fetch and the boot fail. Confidentiality and integrity are not affected. Systems that boot only from local storage are not affected.

The fix drops segments beyond the advertised receive window, bounds queued out-of-order data to the receive window and 256 segments per socket, and makes TCP sequence comparisons wrap-aware (RFC 1982).

### References

- https://ubuntu.com/security/CVE-2026-103945 (`vendor-advisory`)
- https://gitlab.freedesktop.org/gnu-grub/grub/-/commit/bb490645a1cca7f8512dc9c5f82e91ea609e8b4b (`patch`)

## Affected packages

- `grub2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+grub2+in%3Atitle))
  - 2.14@master
  - 2.12@release-26.05
  - 2.14@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600870
