From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librelp: librelp: information disclosure via missing server certificate verification
Date: Fri, 11 Dec 2026 13:58:46 +0000
Message-ID: <600815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600815
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3944)

## [CVE-2026-146714](https://tracker.security.nixos.org/suggestions/by-id/91356) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146714))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Librelp: librelp: information disclosure via missing server certificate verification**
A flaw was found in librelp. When a Reliable Event Logging Protocol (RELP) client configured with Transport Layer Security (TLS) specifies server verification parameters but does not provide its own client certificate, the library silently disables server authentication check. A remote attacker with a valid certificate issued by the same Certificate Authority (CA) who can intercept or redirect network traffic can exploit this vulnerability to impersonate the log server. This results in information disclosure, allowing the attacker to capture sensitive log messages transmitted by the client.

### References

- [RHBZ#2592631](https://bugzilla.redhat.com/show_bug.cgi?id=2592631) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-146714 (`x_refsource_REDHAT`, `vdb-entry`)
- https://github.com/rsyslog/librelp/security/advisories/GHSA-g53f-qj39-w782

## Affected packages

- `librelp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librelp+in%3Atitle))
  - 1.12.0@master
  - 1.12.0@release-26.05
  - 1.12.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600815
