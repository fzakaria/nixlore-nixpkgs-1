From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aerospike-server: security issues < 8.0.0.17
Date: Fri, 11 Dec 2026 12:53:36 +0000
Message-ID: <600784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600784
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3934)

## [CVE-2026-55756](https://tracker.security.nixos.org/suggestions/by-id/91360) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55756))

**9.3 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**Aerospike Database Server: Lua UDF sandbox escape allows remote code execution via unsandboxed standard libraries**
Aerospike Database Server is a flash-optimized, in-memory NoSQL database. From 3.1.3 until 5.7.0.32, 7.1.0.25, 7.2.0.19, 8.0.0.17, and 8.1.2.2, create_state() and validate() in modules/mod-lua/src/main/mod_lua.c call luaL_openlibs() without applying a sandbox, leaving the os, io, debug, code-loading, and package.loadlib capabilities available to uploaded Lua user-defined functions. An attacker can upload a script through the udf-put info-protocol command and execute operating system commands either during validation through top-level statements or when the function is invoked on a record. The commands run as the asd process user, which is root in official Docker images; Community Edition requires no authentication, while Enterprise Edition requires PERM_UDF_ADMIN. This issue is fixed in versions 5.7.0.32, 7.1.0.25, 7.2.0.19, 8.0.0.17, and 8.1.2.2.

### References

- [https://aerospike.com/docs/database/release/security-bulletins/#as-2026-005](https://aerospike.com/docs/database/release/security-bulletins/#as-2026-005) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/security/advisories/GHSA-6xcw-p55g-prjw](https://github.com/aerospike/aerospike-server/security/advisories/GHSA-6xcw-p55g-prjw) (`x_refsource_CONFIRM`)
- [https://github.com/aerospike/aerospike-server/commit/0dbbf31981d9ef8f3f0b2c4a5a3008e30e3b9afb](https://github.com/aerospike/aerospike-server/commit/0dbbf31981d9ef8f3f0b2c4a5a3008e30e3b9afb) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/5357e79e1bc1b071e70f7f5f81122a0e330ca879](https://github.com/aerospike/aerospike-server/commit/5357e79e1bc1b071e70f7f5f81122a0e330ca879) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/59a9d986a788037582e5e3e752cd66ab33a3760b](https://github.com/aerospike/aerospike-server/commit/59a9d986a788037582e5e3e752cd66ab33a3760b) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/970e9c0049adac097fb843a6327d53ac81c21eec](https://github.com/aerospike/aerospike-server/commit/970e9c0049adac097fb843a6327d53ac81c21eec) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/b467e4d3f364453d66bdf0fb3699eeaf00949e03](https://github.com/aerospike/aerospike-server/commit/b467e4d3f364453d66bdf0fb3699eeaf00949e03) (`x_refsource_MISC`)

## [CVE-2026-55702](https://tracker.security.nixos.org/suggestions/by-id/91846) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55702))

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

**Aerospike Database Server: udf-get path traversal allows unauthenticated arbitrary file read**
Aerospike Database Server is a flash-optimized, in-memory NoSQL database. From 3.1.3 until 5.7.0.32, 7.1.0.25, 7.2.0.19, 8.0.0.17, and 8.1.2.2, the udf-get info-protocol command on TCP port 3000 passes its filename parameter to file_read() without path canonicalization or validation in udf_cask_info_get() within as/src/base/udf_cask.c. The handler is registered with PERM_NONE in as/src/base/thr_info.c, so an unauthenticated remote attacker can use traversal sequences to read any file accessible to the asd process user in both Community and Enterprise editions, including deployments where Enterprise authentication is enabled. This issue is fixed in versions 5.7.0.32, 7.1.0.25, 7.2.0.19, 8.0.0.17, and 8.1.2.2.

### References

- [https://aerospike.com/docs/database/release/security-bulletins/#as-2026-001](https://aerospike.com/docs/database/release/security-bulletins/#as-2026-001) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/security/advisories/GHSA-3pvf-mwhw-gmcv](https://github.com/aerospike/aerospike-server/security/advisories/GHSA-3pvf-mwhw-gmcv) (`x_refsource_CONFIRM`)
- [https://github.com/aerospike/aerospike-server/commit/00fda922d86a2ab385a2db885cebc8210bfd53a8](https://github.com/aerospike/aerospike-server/commit/00fda922d86a2ab385a2db885cebc8210bfd53a8) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/0c884817865d34349aa2506787e629287d9ff0f5](https://github.com/aerospike/aerospike-server/commit/0c884817865d34349aa2506787e629287d9ff0f5) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/112fe48f1fa2ccdb526a07f099e33b787f7d354a](https://github.com/aerospike/aerospike-server/commit/112fe48f1fa2ccdb526a07f099e33b787f7d354a) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/3b1586c50f58a64f8911cb7a2ca8fd1dbb81db76](https://github.com/aerospike/aerospike-server/commit/3b1586c50f58a64f8911cb7a2ca8fd1dbb81db76) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/b014dd487752f93d89f7a72116215e3f04b8afcd](https://github.com/aerospike/aerospike-server/commit/b014dd487752f93d89f7a72116215e3f04b8afcd) (`x_refsource_MISC`)

## [CVE-2026-57482](https://tracker.security.nixos.org/suggestions/by-id/92021) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-57482))

**9.3 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**Aerospike Database Server: udf-put path traversal allows arbitrary file write propagated cluster-wide via SMD**
Aerospike Database Server is a flash-optimized, in-memory NoSQL database. From 3.1.3 until 5.7.0.32, 7.1.0.25, 7.2.0.19, 8.0.0.17, and 8.1.2.2, the udf-put info-protocol command on TCP port 3000 accepts path traversal sequences in its filename parameter because udf_cask_info_put() in as/src/base/udf_cask.c checks only whether the name contains a dot. The attacker-controlled write is propagated through the System Metadata subsystem, where udf_cask_smd_accept_cb() writes the supplied content on every cluster node. A remote attacker can write arbitrary files as the asd process user; Community Edition requires no authentication, while Enterprise Edition requires PERM_UDF_ADMIN. This issue is fixed in versions 5.7.0.32, 7.1.0.25, 7.2.0.19, 8.0.0.17, and 8.1.2.2.

### References

- [https://aerospike.com/docs/database/release/security-bulletins/#as-2026-001](https://aerospike.com/docs/database/release/security-bulletins/#as-2026-001) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/security/advisories/GHSA-qp22-87wx-g4c3](https://github.com/aerospike/aerospike-server/security/advisories/GHSA-qp22-87wx-g4c3) (`x_refsource_CONFIRM`)
- [https://github.com/aerospike/aerospike-server/commit/00fda922d86a2ab385a2db885cebc8210bfd53a8](https://github.com/aerospike/aerospike-server/commit/00fda922d86a2ab385a2db885cebc8210bfd53a8) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/0c884817865d34349aa2506787e629287d9ff0f5](https://github.com/aerospike/aerospike-server/commit/0c884817865d34349aa2506787e629287d9ff0f5) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/112fe48f1fa2ccdb526a07f099e33b787f7d354a](https://github.com/aerospike/aerospike-server/commit/112fe48f1fa2ccdb526a07f099e33b787f7d354a) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/3b1586c50f58a64f8911cb7a2ca8fd1dbb81db76](https://github.com/aerospike/aerospike-server/commit/3b1586c50f58a64f8911cb7a2ca8fd1dbb81db76) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/b014dd487752f93d89f7a72116215e3f04b8afcd](https://github.com/aerospike/aerospike-server/commit/b014dd487752f93d89f7a72116215e3f04b8afcd) (`x_refsource_MISC`)

## [CVE-2026-55757](https://tracker.security.nixos.org/suggestions/by-id/91748) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55757))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**Aerospike Database Server: udf-remove path traversal allows arbitrary file deletion propagated cluster-wide via SMD**
Aerospike Database Server is a flash-optimized, in-memory NoSQL database. From 3.1.3 until 5.7.0.32, 7.1.0.25, 7.2.0.19, 8.0.0.17, and 8.1.2.2, the udf-remove info-protocol command on TCP port 3000 accepts path traversal sequences in its filename parameter because udf_cask_info_remove() in as/src/base/udf_cask.c passes the unvalidated name to as_smd_delete_blocking(). The System Metadata subsystem propagates the deletion to every cluster node, where the path is concatenated with the UDF directory and passed to unlink(). A remote attacker can delete files as the asd process user, causing data loss or denial of service; Community Edition requires no authentication, while Enterprise Edition requires PERM_UDF_ADMIN. This issue is fixed in versions 5.7.0.32, 7.1.0.25, 7.2.0.19, 8.0.0.17, and 8.1.2.2.

### References

- [https://aerospike.com/docs/database/release/security-bulletins/#as-2026-001](https://aerospike.com/docs/database/release/security-bulletins/#as-2026-001) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/security/advisories/GHSA-4fhj-cmwj-6gp8](https://github.com/aerospike/aerospike-server/security/advisories/GHSA-4fhj-cmwj-6gp8) (`x_refsource_CONFIRM`)
- [https://github.com/aerospike/aerospike-server/commit/00fda922d86a2ab385a2db885cebc8210bfd53a8](https://github.com/aerospike/aerospike-server/commit/00fda922d86a2ab385a2db885cebc8210bfd53a8) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/0c884817865d34349aa2506787e629287d9ff0f5](https://github.com/aerospike/aerospike-server/commit/0c884817865d34349aa2506787e629287d9ff0f5) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/112fe48f1fa2ccdb526a07f099e33b787f7d354a](https://github.com/aerospike/aerospike-server/commit/112fe48f1fa2ccdb526a07f099e33b787f7d354a) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/3b1586c50f58a64f8911cb7a2ca8fd1dbb81db76](https://github.com/aerospike/aerospike-server/commit/3b1586c50f58a64f8911cb7a2ca8fd1dbb81db76) (`x_refsource_MISC`)
- [https://github.com/aerospike/aerospike-server/commit/b014dd487752f93d89f7a72116215e3f04b8afcd](https://github.com/aerospike/aerospike-server/commit/b014dd487752f93d89f7a72116215e3f04b8afcd) (`x_refsource_MISC`)

## Affected packages

- `aerospike` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aerospike+in%3Atitle))
  - 8.0.0.10@master
  - 8.0.0.10@release-26.05
  - 8.0.0.10@release-26.11

## Affected package maintainers

@kalbasit

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600784
