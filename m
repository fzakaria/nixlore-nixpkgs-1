From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Memray before 1.21.0 XSS via Thread Names in HTML Reports
Date: Fri, 11 Dec 2026 16:05:52 +0000
Message-ID: <600875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600875
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3965)

## [CVE-2026-149692](https://tracker.security.nixos.org/suggestions/by-id/91753) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149692))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**Memray before 1.21.0 XSS via Thread Names in HTML Reports**
Memray before 1.21.0 contains a cross-site scripting vulnerability that allows attackers to inject scripts by embedding unescaped thread names in flamegraph and table HTML reports. Attackers controlling a profiled thread name or supplying a crafted capture file can execute JavaScript via the innerHTML tooltip or tid column when users open reports.

### References

- https://github.com/bloomberg/memray/pull/1068 (`patch`, `issue-tracking`)
- [memray v1.21.0 Release Notes](https://github.com/bloomberg/memray/releases/tag/v1.21.0) (`release-notes`)
- https://github.com/bloomberg/memray/commit/47c92a7d6634f03097a2b9496797637b7e2f3845 (`patch`)
- https://github.com/bloomberg/memray/blob/v1.20.0/src/memray/reporters/table.py#L54-L69 (`technical-description`)
- https://github.com/bloomberg/memray/blob/v1.20.0/src/memray/reporters/flamegraph.py#L264-L284 (`technical-description`)
- [VulnCheck Advisory: Memray before 1.21.0 XSS via Thread Names in HTML Reports](https://www.vulncheck.com/advisories/memray-before-1.21.0-xss-via-thread-names-in-html-reports) (`third-party-advisory`)
- https://github.com/bloomberg/memray/blob/v1.20.0/src/memray/reporters/assets/common.js#L206-L219 (`technical-description`)

## Affected packages

- `memray` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+memray+in%3Atitle))
  - 1.19.3@master
  - 1.19.3@release-26.05
  - 1.19.3@release-26.11
- `python313Packages.memray` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.memray+in%3Atitle))
  - 1.19.3@master
  - 1.19.3@release-26.05
  - 1.19.3@release-26.11
- `python314Packages.memray` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.memray+in%3Atitle))
  - 1.19.3@master
  - 1.19.3@release-26.05
  - 1.19.3@release-26.11

## Affected package maintainers

@fabaff

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600875
