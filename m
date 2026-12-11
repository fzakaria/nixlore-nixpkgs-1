From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zerobyte before 0.44.1 Cross-Site Request Forgery via Backup Forget Endpoint
Date: Fri, 11 Dec 2026 16:05:59 +0000
Message-ID: <600878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600878
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3968)

## [CVE-2026-149962](https://tracker.security.nixos.org/suggestions/by-id/91868) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149962))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:N/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**Zerobyte before 0.44.1 Cross-Site Request Forgery via Backup Forget Endpoint**
Zerobyte before 0.44.1 contains a cross-site request forgery vulnerability in its cookie-authenticated /api/v1 API that lacks CSRF token or Origin checks on SameSite=Lax session cookies. Attackers controlling a same-site origin can lure a signed-in operator into submitting a form to POST /api/v1/backups/:shortId/forget, triggering restic forget --prune and prematurely deleting snapshots.

### References

- [Zerobyte v0.44.1 Release Notes](https://github.com/nicotsx/zerobyte/releases/tag/v0.44.1) (`release-notes`)
- [GitHub Security Advisory (GHSA-fqq6-xp8v-m9r2)](https://github.com/nicotsx/zerobyte/security/advisories/GHSA-fqq6-xp8v-m9r2) (`vendor-advisory`)
- https://github.com/nicotsx/zerobyte/commit/c0c4ab75bed928869e0863d711610c98e0e6aab9 (`patch`)
- https://github.com/nicotsx/zerobyte/blob/v0.44.0/app/server/modules/auth/auth.middleware.ts#L31-L117 (`technical-description`)
- https://github.com/nicotsx/zerobyte/blob/v0.44.0/app/server/modules/backups/backups.controller.ts#L107-L113 (`technical-description`)
- [VulnCheck Advisory: Zerobyte before 0.44.1 Cross-Site Request Forgery via Backup Forget Endpoint](https://www.vulncheck.com/advisories/zerobyte-before-0.44.1-cross-site-request-forgery-via-backup-forget-endpoint) (`third-party-advisory`)

## Affected packages

- `zerobyte` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+zerobyte+in%3Atitle))
  - 0.43.2@master
  - 0.43.2@release-26.11

## Affected package maintainers

@pbek

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600878
