From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aiortc before 1.17.0 Infinite Loop via Zero-Length SCTP Parameter
Date: Fri, 11 Dec 2026 13:59:00 +0000
Message-ID: <600820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600820
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3949)

## [CVE-2026-149956](https://tracker.security.nixos.org/suggestions/by-id/91453) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149956))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**aiortc before 1.17.0 Infinite Loop via Zero-Length SCTP Parameter**
aiortc before 1.17.0 contains an infinite loop vulnerability in decode_params() that allows remote WebRTC peers to exhaust memory by sending zero-length SCTP chunk parameters. Attackers completing the DTLS handshake can send a single INIT or RE-CONFIG packet with a zero-length parameter to block the asyncio event loop and deny service to all connections.

### References

- [aiortc 1.17.0 Release Notes](https://github.com/aiortc/aiortc/releases/tag/1.17.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-8mcm-rpf2-v8x9)](https://github.com/aiortc/aiortc/security/advisories/GHSA-8mcm-rpf2-v8x9) (`vendor-advisory`)
- https://github.com/aiortc/aiortc/commit/822dd8e6e6ce0813991505ee641b4c9629f455e9 (`patch`)
- https://github.com/aiortc/aiortc/blob/1.16.0/src/aiortc/rtcsctptransport.py#L112-L119 (`technical-description`)
- [VulnCheck Advisory: aiortc before 1.17.0 Infinite Loop via Zero-Length SCTP Parameter](https://www.vulncheck.com/advisories/aiortc-before-1.17.0-infinite-loop-via-zero-length-sctp-parameter) (`third-party-advisory`)

## Affected packages

- `python313Packages.aiortc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.aiortc+in%3Atitle))
  - 1.15.0@master
  - 1.14.0@release-26.05
  - 1.15.0@release-26.11
- `python314Packages.aiortc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.aiortc+in%3Atitle))
  - 1.15.0@master
  - 1.14.0@release-26.05
  - 1.15.0@release-26.11

## Affected package maintainers

@gesperon

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600820
