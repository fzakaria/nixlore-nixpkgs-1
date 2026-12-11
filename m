From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: django-import-export before 4.4.6 Authorization Bypass via Primary Key Reassignment on Import
Date: Fri, 11 Dec 2026 13:20:18 +0000
Message-ID: <600795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600795
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3936)

## [CVE-2026-149969](https://tracker.security.nixos.org/suggestions/by-id/91297) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149969))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**django-import-export before 4.4.6 Authorization Bypass via Primary Key Reassignment on Import**
django-import-export before 4.4.6 contains an authorization bypass vulnerability in the import row update path that allows authenticated users to overwrite out-of-scope records by reassigning primary keys. Attackers with import permission can supply an in-scope import_id_fields identifier alongside an out-of-scope primary key, causing instance.save() to overwrite records outside their scoped queryset.

### References

- [django-import-export 4.4.6 Release Notes](https://github.com/django-import-export/django-import-export/releases/tag/4.4.6) (`release-notes`)
- [GitHub Security Advisory (GHSA-jxgg-j4fr-4v6r)](https://github.com/django-import-export/django-import-export/security/advisories/GHSA-jxgg-j4fr-4v6r) (`vendor-advisory`)
- https://github.com/django-import-export/django-import-export/blob/4.4.5/import_export/resources.py#L310-L328 (`technical-description`)
- https://github.com/django-import-export/django-import-export/blob/4.4.5/import_export/resources.py#L714-L759 (`technical-description`)
- https://github.com/django-import-export/django-import-export/commit/6de993062ff942e63d93249ec1d2fa9eb1930a95 (`patch`)
- https://github.com/django-import-export/django-import-export/blob/4.4.5/import_export/instance_loaders.py#L24-L35 (`technical-description`)
- [VulnCheck Advisory: django-import-export before 4.4.6 Authorization Bypass via Primary Key Reassignment on Import](https://www.vulncheck.com/advisories/django-import-export-before-4.4.6-authorization-bypass-via-primary-key-reassignment-on-import) (`third-party-advisory`)

## Affected packages

- `python313Packages.django-import-export` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.django-import-export+in%3Atitle))
  - 4.4.5@master
  - 4.4.1@release-26.05
  - 4.4.5@release-26.11
- `python314Packages.django-import-export` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.django-import-export+in%3Atitle))
  - 4.4.5@master
  - 4.4.1@release-26.05
  - 4.4.5@release-26.11

## Affected package maintainers

@sephii

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600795
