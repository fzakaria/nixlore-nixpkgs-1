From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pangolin 1.19.3 before 1.27.2 Missing Authorization via p-host Header in Browser Gateway
Date: Fri, 11 Dec 2026 16:04:47 +0000
Message-ID: <600864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600864
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3954)

## [CVE-2026-149952](https://tracker.security.nixos.org/suggestions/by-id/91556) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149952))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**Pangolin 1.19.3 before 1.27.2 Missing Authorization via p-host Header in Browser Gateway**
Pangolin 1.19.3 before 1.27.2 contains a missing authorization vulnerability in the /rdp, /ssh and /vnc browser gateway pages that trusts the client-supplied p-host header. Unauthenticated attackers who know a resource's domain can request the /rdp page with p-host set to it to obtain the decrypted gateway authToken, internal IP and port.

### References

- [pangolin 1.27.2 Release Notes](https://github.com/fosrl/pangolin/releases/tag/1.27.2) (`release-notes`)
- [GitHub Security Advisory (GHSA-644r-xxfr-r2cx)](https://github.com/fosrl/pangolin/security/advisories/GHSA-644r-xxfr-r2cx) (`vendor-advisory`)
- https://github.com/fosrl/pangolin/blob/1.27.1/src/app/rdp/page.tsx#L14-L30 (`technical-description`)
- https://github.com/fosrl/pangolin/commit/a8c2b1f3a3d396467dfb5d47f4392e8b57320ec9 (`patch`)
- https://github.com/fosrl/pangolin/blob/1.27.1/src/lib/getBrowserTargetForRequest.ts#L7-L16 (`technical-description`)
- https://github.com/fosrl/pangolin/blob/1.27.1/server/routers/browserGatewayTarget/getBrowserTarget.ts#L40-L80 (`technical-description`)
- [VulnCheck Advisory: Pangolin 1.19.3 before 1.27.2 Missing Authorization via p-host Header in Browser Gateway](https://www.vulncheck.com/advisories/pangolin-1.19.3-before-1.27.2-missing-authorization-via-p-host-header-in-browser-gateway) (`third-party-advisory`)

## Affected packages

- `fosrl-pangolin` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fosrl-pangolin+in%3Atitle))
  - 1.27.1@master
  - 1.27.1@release-26.05
  - 1.27.1@release-26.11

## Affected package maintainers

@water-sucks, @jackrosenberg

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600864
