From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CESNET libyang 6.4.13 Out-of-Bounds Read via lyd_parse_data_mem_len
Date: Fri, 11 Dec 2026 16:06:05 +0000
Message-ID: <600879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600879
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3969)

## [CVE-2026-149690](https://tracker.security.nixos.org/suggestions/by-id/91907) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149690))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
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

**CESNET libyang 6.4.13 Out-of-Bounds Read via lyd_parse_data_mem_len**
CESNET libyang 6.4.13 contains an out-of-bounds read vulnerability in its JSON, XML and YANG parsers when handling bounded memory input from lyd_parse_data_mem_len() or ly_in_new_memory_chunk(). Attackers can supply crafted JSON, XML or YANG data lacking a NUL terminator, causing lexers to read past the heap buffer and crash the application.

### References

- https://github.com/CESNET/libyang/blob/v6.4.13/src/json.c#L89-L99 (`technical-description`)
- https://github.com/CESNET/libyang/blob/v6.4.13/src/xml.c#L289-L311 (`technical-description`)
- https://github.com/CESNET/libyang/blob/v6.4.13/src/tree_data.c#L222-L235 (`technical-description`)
- [GitHub Security Advisory (GHSA-7qcm-pgq6-3fgf)](https://github.com/CESNET/libyang/security/advisories/GHSA-7qcm-pgq6-3fgf) (`vendor-advisory`)
- https://github.com/CESNET/libyang/blob/v6.4.13/src/parser_yang.c#L4884-L4905 (`technical-description`)
- https://github.com/CESNET/libyang/commit/73026b0d6ee78c565236dc4ebacd28e136295306 (`patch`)
- https://github.com/CESNET/libyang/commit/a196223e260bb8137f1e7395bda5827302c0c479 (`patch`)
- https://github.com/CESNET/libyang/commit/bd1c898c2b7fb89e518f48b519bb107895df5e86 (`patch`)
- [VulnCheck Advisory: CESNET libyang 6.4.13 Out-of-Bounds Read via lyd_parse_data_mem_len](https://www.vulncheck.com/advisories/cesnet-libyang-6.4.13-out-of-bounds-read-via-lyd-parse-data-mem-len) (`third-party-advisory`)

## Affected packages

- `libyang` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libyang+in%3Atitle))
  - 6.4.13@master
  - 3.13.6@release-26.05
  - 3.13.6@release-26.11

## Affected package maintainers

@woffs

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600879
