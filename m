From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: numcodecs 0.1.0 before 0.15.2, 0.16.0 before 0.16.6, and 0.17.0 before 0.17.1 RCE via Pickle Codec
Date: Fri, 11 Dec 2026 13:58:33 +0000
Message-ID: <600813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600813
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3942)

## [CVE-2026-149205](https://tracker.security.nixos.org/suggestions/by-id/91317) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149205))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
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
- Modified User Interaction (MUI): Passive (P)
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

**numcodecs 0.1.0 before 0.15.2, 0.16.0 before 0.16.6, and 0.17.0 before 0.17.1 RCE via Pickle Codec**
numcodecs 0.1.0 before 0.15.2, 0.16.0 before 0.16.6, and 0.17.0 before 0.17.1 contains a deserialization of untrusted data vulnerability in Pickle.decode that passes chunk bytes directly to pickle.loads. Attackers can publish arrays whose metadata, such as a Zarr v2 .zarray file, names the default-registered pickle codec with malicious chunk data to execute code when victims read them.

### References

- [v0.15.2 Release Notes](https://github.com/zarr-developers/numcodecs/releases/tag/v0.15.2) (`release-notes`)
- [v0.16.6 Release Notes](https://github.com/zarr-developers/numcodecs/releases/tag/v0.16.6) (`release-notes`)
- [v0.17.1 Release Notes](https://github.com/zarr-developers/numcodecs/releases/tag/v0.17.1) (`release-notes`)
- [GitHub Security Advisory (GHSA-jqc8-qjfv-5m6r)](https://github.com/zarr-developers/numcodecs/security/advisories/GHSA-jqc8-qjfv-5m6r) (`vendor-advisory`)
- https://github.com/zarr-developers/numcodecs/blob/v0.17.0/src/numcodecs/pickles.py#L41-L43 (`technical-description`)
- https://github.com/zarr-developers/numcodecs/blob/v0.17.0/src/numcodecs/__init__.py#L92-L94 (`technical-description`)
- https://github.com/zarr-developers/numcodecs/commit/40c29ef2a886f74df10a5debe5db868c11432f4d (`patch`)
- https://github.com/zarr-developers/numcodecs/commit/54fc2744c5d08adcb1f987204d690d41dfc48785 (`patch`)
- https://github.com/zarr-developers/numcodecs/commit/c00099581671a7bb5b8d7db6a90ade4d02212891 (`patch`)
- [VulnCheck Advisory: numcodecs 0.1.0 before 0.15.2, 0.16.0 before 0.16.6, and 0.17.0 before 0.17.1 RCE via Pickle Codec](https://www.vulncheck.com/advisories/numcodecs-0.1.0-before-0.15.2-0.16.0-before-0.16.6-and-0.17.0-before-0.17.1-rce-via-pickle-codec) (`third-party-advisory`)

## Affected packages

- `python313Packages.numcodecs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.numcodecs+in%3Atitle))
  - 0.16.5@master
  - 0.16.3@release-26.05
  - 0.16.5@release-26.11
- `python314Packages.numcodecs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.numcodecs+in%3Atitle))
  - 0.16.5@master
  - 0.16.3@release-26.05
  - 0.16.5@release-26.11

## Affected package maintainers

@doronbehar

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600813
