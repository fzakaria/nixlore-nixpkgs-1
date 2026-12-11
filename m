From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rsyslog: rsyslog: kernel log record manipulation via secondary pri token re-parsing
Date: Fri, 11 Dec 2026 16:05:54 +0000
Message-ID: <600876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600876
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3966)

## [CVE-2026-146723](https://tracker.security.nixos.org/suggestions/by-id/91807) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146723))

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Rsyslog: rsyslog: kernel log record manipulation via secondary pri token re-parsing**
A flaw was found in rsyslog's kernel logging module (imklog). A local user can exploit this vulnerability by submitting log entries containing secondary Priority (PRI) tokens, which define log classification metadata. The module improperly re-parses these embedded tokens within the log message text, enabling an attacker to forge log severity levels or cause kernel log lines to be silently dropped, thereby compromising log integrity.

### References

- [RHBZ#2594165](https://bugzilla.redhat.com/show_bug.cgi?id=2594165) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-146723 (`x_refsource_REDHAT`, `vdb-entry`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/600876
