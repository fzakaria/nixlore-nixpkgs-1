From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rsyslog: rsyslog: denial of service via oversized journal fields
Date: Fri, 11 Dec 2026 16:04:59 +0000
Message-ID: <600867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600867
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3957)

## [CVE-2026-146721](https://tracker.security.nixos.org/suggestions/by-id/91603) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146721))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Rsyslog: rsyslog: denial of service via oversized journal fields**
A flaw was found in rsyslog's imjournal module. A local attacker with permission to write system logs can submit oversized log entries, which are loaded directly into memory before size or rate limits are enforced. This can exhaust available memory and fill the storage disk, resulting in a Denial of Service (DoS).

### References

- [RHBZ#2593269](https://bugzilla.redhat.com/show_bug.cgi?id=2593269) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-146721 (`x_refsource_REDHAT`, `vdb-entry`)
- https://github.com/rsyslog/rsyslog/security/advisories/GHSA-pff6-5vr4-hf2h

## Affected packages

- `rsyslog` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rsyslog+in%3Atitle))
  - 8.2610.0@master
  - 8.2610.0@release-26.05
  - 8.2610.0@release-26.11
- `rsyslog-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rsyslog-light+in%3Atitle))
  - 8.2610.0@master
  - 8.2610.0@release-26.05
  - 8.2610.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600867
