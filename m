From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stack Exhaustion in Google VirusTotal YARA Textual Rule Compilation via Unbounded AST Recursion
Date: Fri, 11 Dec 2026 13:58:28 +0000
Message-ID: <600812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600812
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3941)

## [CVE-2026-142639](https://tracker.security.nixos.org/suggestions/by-id/90734) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142639))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**Stack Exhaustion in Google VirusTotal YARA Textual Rule Compilation via Unbounded AST Recursion**
Uncontrolled Recursion (CWE-674) in textual rule compilation (yr_re_node_destroy() in libyara/re.c and _yr_atoms_tree_node_destroy() in libyara/atoms.c) in Google VirusTotal YARA versions 3.9.0 before 4.6.0 allows an attacker to cause a Denial of Service (C-stack overflow and process termination) via a crafted textual YARA rule containing deeply nested regular expression or hex-string '|' alternatives or parenthesized groups.

Because YARA's Bison grammars constructed unbounded left-deep Abstract Syntax Trees (ASTs) in constant parser stack space after RE_MAX_AST_LEVELS enforcement was removed in 3.9.0, failing rule compilation with ERROR_REGULAR_EXPRESSION_TOO_COMPLEX or a parse error caused recursive AST destruction to exhaust the C call stack. This issue is triggered through normal textual rule compilation in yara, yarac, or libyara and does not require loading pre-compiled rules.

YARA 4.6.0 resolves this by enforcing RE_MAX_AST_LEVELS (2000) in libyara/re_grammar.y and libyara/hex_grammar.y and converting yr_re_node_destroy() and _yr_atoms_tree_node_destroy() to iterative in-place destruction.

### References

- https://github.com/VirusTotal/yara/releases/tag/v4.6.0 (`release-notes`)
- https://github.com/VirusTotal/yara/commit/034623f551bf2c9984bbd88329a271c3cef19e48 (`patch`)

## Affected packages

- `yara` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+yara+in%3Atitle))
  - 4.5.7@master
  - 4.5.5@release-26.05
  - 4.5.7@release-26.11

## Affected package maintainers

@fabaff

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600812
