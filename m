From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.reportlab: security issues < 5.1.3
Date: Fri, 11 Dec 2026 12:55:56 +0000
Message-ID: <600785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600785
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3935)

## [CVE-2026-149218](https://tracker.security.nixos.org/suggestions/by-id/91735) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149218))

**8.2 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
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

**ReportLab before 5.1.3 Inadequate Encryption Strength via 40-bit RC4 Default**
ReportLab before 5.1.3 contains an inadequate encryption strength vulnerability because the encryptionStrength setting in rl_settings.py defaults to 40-bit RC4. Attackers who obtain PDFs encrypted via StandardEncryption without an explicit strength can brute-force the 40-bit key offline to read protected documents.

### References

- https://github.com/rptlab/reportlab/commit/251a03b75c0d01a0ce2cd15dc21a7c0078a2882f (`patch`)
- https://github.com/rptlab/reportlab/blob/33a7975bfd3f500a3f880364c4cee59d88a615d5/CHANGES.md (`release-notes`)
- [VulnCheck Advisory: ReportLab before 5.1.3 Inadequate Encryption Strength via 40-bit RC4 Default](https://www.vulncheck.com/advisories/reportlab-before-5.1.3-inadequate-encryption-strength-via-40-bit-rc4-default) (`third-party-advisory`)
- https://github.com/rptlab/reportlab/blob/3257c7cb20e781c6e33adc589ac0eb5d9d7f7114/src/reportlab/rl_settings.py#L162 (`technical-description`)
- https://github.com/rptlab/reportlab/blob/3257c7cb20e781c6e33adc589ac0eb5d9d7f7114/src/reportlab/lib/pdfencrypt.py#L60-L80 (`technical-description`)

## [CVE-2026-149215](https://tracker.security.nixos.org/suggestions/by-id/91762) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149215))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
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
- Modified Privileges Required (MPR): None (N)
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

**ReportLab before 5.1.3 Denial of Service via Unbounded Shift in rl_safe_eval**
ReportLab before 5.1.3 contains an excessive memory allocation vulnerability in the rl_safe_eval sandbox that leaves shift operators and integer multiplication unbounded. Attackers supplying expressions through rl_safe_eval, rl_safe_exec, or DocAssign, DocExec, DocPara and similar flowables can submit 1 << 10**10 to exhaust process memory.

### References

- https://github.com/rptlab/reportlab/commit/251a03b75c0d01a0ce2cd15dc21a7c0078a2882f (`patch`)
- https://github.com/rptlab/reportlab/blob/33a7975bfd3f500a3f880364c4cee59d88a615d5/CHANGES.md (`release-notes`)
- [VulnCheck Advisory: ReportLab before 5.1.3 Denial of Service via Unbounded Shift in rl_safe_eval](https://www.vulncheck.com/advisories/reportlab-before-5.1.3-denial-of-service-via-unbounded-shift-in-rl-safe-eval) (`third-party-advisory`)
- https://github.com/rptlab/reportlab/blob/3257c7cb20e781c6e33adc589ac0eb5d9d7f7114/src/reportlab/lib/rl_safe_eval.py#L783-L795 (`technical-description`)
- https://github.com/rptlab/reportlab/blob/3257c7cb20e781c6e33adc589ac0eb5d9d7f7114/src/reportlab/lib/rl_safe_eval.py#L1225-L1248 (`technical-description`)
- https://github.com/rptlab/reportlab/blob/3257c7cb20e781c6e33adc589ac0eb5d9d7f7114/src/reportlab/platypus/doctemplate.py#L1238-L1278 (`technical-description`)

## Affected packages

- `python313Packages.reportlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.reportlab+in%3Atitle))
  - 5.1.0@master
  - 4.4.10@release-26.05
  - 5.1.0@release-26.11
- `python314Packages.reportlab` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.reportlab+in%3Atitle))
  - 5.1.0@master
  - 4.4.10@release-26.05
  - 5.1.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600785
