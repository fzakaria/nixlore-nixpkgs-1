From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glib-networking: glib-networking: denial of service and information disclosure via crafted tls client-ca list
Date: Fri, 11 Dec 2026 16:06:32 +0000
Message-ID: <600885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600885
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3974)

## [CVE-2026-2574](https://tracker.security.nixos.org/suggestions/by-id/92066) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-2574))

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Glib-networking: glib-networking: denial of service and information disclosure via crafted tls client-ca list**
A flaw was found in glib-networking. A malicious Transport Layer Security (TLS) server can exploit an out-of-bounds read and invalid free vulnerability when a client using the OpenSSL backend connects. By advertising a specially crafted client-CA list, the server can trigger an issue where memory is accessed outside of its allocated buffer and subsequently freed incorrectly. This can lead to a denial-of-service and potentially disclose limited heap memory.

### References

- [RHBZ#2440139](https://bugzilla.redhat.com/show_bug.cgi?id=2440139) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-2574 (`vdb-entry`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/glib-networking/-/issues/228

### Additional comment
```
Fixed in 2.90.0. Would need something for 26.05. Patch: https://gitlab.gnome.org/GNOME/glib-networking/-/commit/c3c84b269165f2a312d47fa15c5cbc7f8ead7631
```
## Affected packages

- `glib-networking` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+glib-networking+in%3Atitle))
  - 2.90.0@master
  - 2.80.1@release-26.05
  - 2.90.0@release-26.11

## Affected package maintainers

@bobby285271, @nekowinston, @thunze, @jtojnar, @theCapypara

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600885
