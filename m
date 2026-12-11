From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmuxinator: security issues < 3.4.3
Date: Fri, 11 Dec 2026 12:51:55 +0000
Message-ID: <600783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600783
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3933)

## [CVE-2026-149554](https://tracker.security.nixos.org/suggestions/by-id/91726) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149554))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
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
- Modified Attack Vector (MAV): Local (L)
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

**tmuxinator from 0.10.0 before 3.4.3 Command Injection via tmux Format Sequences in Captured Session Values**
Tmuxinator from 0.10.0 before 3.4.3 contains a command injection vulnerability in the tmuxinator new <project> <session> command that copies unsanitized tmux format sequences. Attackers controlling a directory or window name, such as in a cloned repository, can embed #(...) formats that tmux executes as shell commands when the victim starts the generated project.

### References

- [tmuxinator v3.4.3 Release Notes](https://github.com/tmuxinator/tmuxinator/releases/tag/v3.4.3) (`release-notes`)
- [GitHub Security Advisory (GHSA-7fw8-m7rf-w5g9)](https://github.com/tmuxinator/tmuxinator/security/advisories/GHSA-7fw8-m7rf-w5g9) (`vendor-advisory`)
- https://github.com/tmuxinator/tmuxinator/blob/v3.4.2/lib/tmuxinator/cli.rb#L155-L182 (`technical-description`)
- https://github.com/tmuxinator/tmuxinator/commit/3d03510365859e9f65e9050d4ec7d51a206e4ae7 (`patch`)
- [VulnCheck Advisory: tmuxinator from 0.10.0 before 3.4.3 Command Injection via tmux Format Sequences in Captured Session Values](https://www.vulncheck.com/advisories/tmuxinator-from-0.10.0-before-3.4.3-command-injection-via-tmux-format-sequences-in-captured-session-values) (`third-party-advisory`)

## [CVE-2026-149552](https://tracker.security.nixos.org/suggestions/by-id/91849) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149552))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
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
- Modified Attack Vector (MAV): Local (L)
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

**tmuxinator from 0.10.0 before 3.4.3 OS Command Injection via Captured Pane Paths**
tmuxinator from 0.10.0 before 3.4.3 contains an OS command injection vulnerability in new_project_with_session in lib/tmuxinator/cli.rb that writes unescaped pane_current_path values into 'cd' commands. Attackers controlling a directory name open in a victim's tmux pane can embed shell metacharacters like ';' or '$(...)' to run commands as the victim when the project starts.

### References

- [tmuxinator v3.4.3 Release Notes](https://github.com/tmuxinator/tmuxinator/releases/tag/v3.4.3) (`release-notes`)
- [GitHub Security Advisory (GHSA-7fw8-m7rf-w5g9)](https://github.com/tmuxinator/tmuxinator/security/advisories/GHSA-7fw8-m7rf-w5g9) (`vendor-advisory`)
- https://github.com/tmuxinator/tmuxinator/blob/v3.4.2/lib/tmuxinator/cli.rb#L170-L182 (`technical-description`)
- https://github.com/tmuxinator/tmuxinator/commit/d829e3db8c1ea9b89a159ad1dce4ff8ff26c42d6 (`patch`)
- [VulnCheck Advisory: tmuxinator from 0.10.0 before 3.4.3 OS Command Injection via Captured Pane Paths](https://www.vulncheck.com/advisories/tmuxinator-from-0.10.0-before-3.4.3-os-command-injection-via-captured-pane-paths) (`third-party-advisory`)

## [CVE-2026-149555](https://tracker.security.nixos.org/suggestions/by-id/92127) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149555))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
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
- Modified Attack Vector (MAV): Local (L)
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

**tmuxinator from 0.10.0 before 3.4.3 Command Injection via Control Characters in Captured Pane Paths**
tmuxinator from 0.10.0 before 3.4.3 contains a command injection vulnerability in the tmuxinator new command that copies captured tmux pane paths without rejecting control characters. Attackers controlling a directory name with an embedded newline can inject commands that tmux send-keys types into the shell, executing them as the victim when the project starts.

### References

- [tmuxinator v3.4.3 Release Notes](https://github.com/tmuxinator/tmuxinator/releases/tag/v3.4.3) (`release-notes`)
- [GitHub Security Advisory (GHSA-7fw8-m7rf-w5g9)](https://github.com/tmuxinator/tmuxinator/security/advisories/GHSA-7fw8-m7rf-w5g9) (`vendor-advisory`)
- https://github.com/tmuxinator/tmuxinator/blob/v3.4.2/lib/tmuxinator/cli.rb#L155-L182 (`technical-description`)
- https://github.com/tmuxinator/tmuxinator/commit/3d03510365859e9f65e9050d4ec7d51a206e4ae7 (`patch`)
- [VulnCheck Advisory: tmuxinator from 0.10.0 before 3.4.3 Command Injection via Control Characters in Captured Pane Paths](https://www.vulncheck.com/advisories/tmuxinator-from-0.10.0-before-3.4.3-command-injection-via-control-characters-in-captured-pane-paths) (`third-party-advisory`)

## [CVE-2026-149553](https://tracker.security.nixos.org/suggestions/by-id/91877) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149553))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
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
- Modified Attack Vector (MAV): Local (L)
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

**tmuxinator from 0.10.0 before 3.4.3 Template Injection via Captured Session Values**
tmuxinator from 0.10.0 before 3.4.3 contains a template injection vulnerability in new_project_with_session in lib/tmuxinator/cli.rb that writes captured session values without neutralizing ERB tags. Attackers controlling a directory name open in a tmux pane or a tmux window name can embed ERB tags that execute Ruby code as the victim when the project loads.

### References

- [tmuxinator v3.4.3 Release Notes](https://github.com/tmuxinator/tmuxinator/releases/tag/v3.4.3) (`release-notes`)
- [GitHub Security Advisory (GHSA-7fw8-m7rf-w5g9)](https://github.com/tmuxinator/tmuxinator/security/advisories/GHSA-7fw8-m7rf-w5g9) (`vendor-advisory`)
- https://github.com/tmuxinator/tmuxinator/blob/v3.4.2/lib/tmuxinator/project.rb#L134 (`technical-description`)
- https://github.com/tmuxinator/tmuxinator/blob/v3.4.2/lib/tmuxinator/cli.rb#L184-L200 (`technical-description`)
- https://github.com/tmuxinator/tmuxinator/commit/10ca21ba491b6c08e814c47ac5a6e16a3746c0d0 (`patch`)
- [VulnCheck Advisory: tmuxinator from 0.10.0 before 3.4.3 Template Injection via Captured Session Values](https://www.vulncheck.com/advisories/tmuxinator-from-0.10.0-before-3.4.3-template-injection-via-captured-session-values) (`third-party-advisory`)

## Affected packages

- `tmuxinator` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tmuxinator+in%3Atitle))
  - 3.4.2@master
  - 3.3.7@release-26.05
  - 3.4.2@release-26.11

## Affected package maintainers

@auntieNeo

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600783
