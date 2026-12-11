From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rsyslog: rsyslog7: rsyslog: template option.json/sql/stdsql disclose memory for messages containing a nul byte
Date: Fri, 11 Dec 2026 16:06:52 +0000
Message-ID: <600888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600888
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3977)

## [CVE-2026-146712](https://tracker.security.nixos.org/suggestions/by-id/92137) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146712))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Rsyslog: rsyslog7: rsyslog: template option.json/sql/stdsql disclose memory for messages containing a nul byte**
A flaw was found in rsyslog. An attacker capable of submitting log inputs containing null bytes can trigger an out-of-bounds memory read when template-level escaping options are enabled. This issue occurs because the template processor incorrectly handles null bytes, reading past the string boundary and appending internal process memory to output log records. As a result, an attacker with access to the log destination can view sensitive process heap memory, leading to information disclosure.

### References

- [RHBZ#2591216](https://bugzilla.redhat.com/show_bug.cgi?id=2591216) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-146712 (`x_refsource_REDHAT`, `vdb-entry`)
- http://www.openwall.com/lists/oss-security/2026/12/08/6
- http://www.openwall.com/lists/oss-security/2026/12/08/12
- https://github.com/rsyslog/rsyslog/security/advisories/GHSA-qr2x-3mj6-4rwf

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
GitHub: https://github.com/NixOS/nixpkgs/issues/600888
