From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Domoticz through 2026.4 Stack-based Buffer Overflow via order Parameter in GetJSonDevices
Date: Fri, 11 Dec 2026 16:05:15 +0000
Message-ID: <600872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600872
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3962)

## [CVE-2026-71994](https://tracker.security.nixos.org/suggestions/by-id/91730) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-71994))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Domoticz through 2026.4 Stack-based Buffer Overflow via order Parameter in GetJSonDevices**
Domoticz through 2026.4 prior to commit f264540 contains a stack-based buffer overflow vulnerability in CWebServer::GetJSonDevices() in main/WebServer.cpp that allows authenticated attackers to crash the Domoticz process by sending an overly long order parameter to the getdevices JSON API. The order value is checked only for alphabetic characters and is then written with sprintf() into the fixed 50-byte szOrderBy stack buffer when building the ORDER BY clause, so any alphabetic value longer than 33 characters overflows the buffer.

### References

- [Patch Commit](https://github.com/domoticz/domoticz/commit/f26454093dac5f5e7faa56154401815b4a1b87d1) (`patch`)
- [VulnCheck Advisory: Domoticz through 2026.4 Stack-based Buffer Overflow via order Parameter in GetJSonDevices](https://www.vulncheck.com/advisories/domoticz-through-2026.4-stack-based-buffer-overflow-via-order-parameter-in-getjsondevices) (`third-party-advisory`)

## Affected packages

- `domoticz` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+domoticz+in%3Atitle))
  - 2026.4@master
  - 2024.7@release-26.05
  - 2026.4@release-26.11

## Affected package maintainers

@LennyPenny, @nuxeh

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600872
