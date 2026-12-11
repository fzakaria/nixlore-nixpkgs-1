From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsmasq 2.93 Signal Handler Race Condition in DNSSEC TCP Child Pipe
Date: Fri, 11 Dec 2026 16:06:50 +0000
Message-ID: <600887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600887
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3976)

## [CVE-2026-149676](https://tracker.security.nixos.org/suggestions/by-id/92076) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149676))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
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

**dnsmasq 2.93 Signal Handler Race Condition in DNSSEC TCP Child Pipe**
dnsmasq 2.93 contains a signal handler race condition that allows remote attackers to corrupt memory by interleaving PIPE_OP_KILLED messages with child-to-parent pipe data during DNSSEC TCP validation. Attackers controlling an authoritative DNS server can stall TCP exchanges past CHILD_LIFETIME so cache_recv_insert() parses packet bytes as framing, poisoning the cache and enabling code execution as the dnsmasq user.

### References

- https://thekelleys.org.uk/gitweb/?p=dnsmasq.git%3Ba=blob%3Bf=src/cache.c%3Bhb=v2.93#l986 (`technical-description`)
- https://thekelleys.org.uk/gitweb/?p=dnsmasq.git%3Ba=blob%3Bf=src/dnsmasq.c%3Bhb=v2.93#l1357 (`technical-description`)
- https://thekelleys.org.uk/gitweb/?p=dnsmasq.git%3Ba=commit%3Bh=295d5467055ecdbad118748fde788c13d2966887 (`patch`)
- https://thekelleys.org.uk/gitweb/?p=dnsmasq.git%3Ba=commit%3Bh=c090f1d17b280c98630914334d341a2fa3318117 (`technical-description`)
- [VulnCheck Advisory: dnsmasq 2.93 Signal Handler Race Condition in DNSSEC TCP Child Pipe](https://www.vulncheck.com/advisories/dnsmasq-2.93-signal-handler-race-condition-in-dnssec-tcp-child-pipe) (`third-party-advisory`)

## Affected packages

- `dnsmasq` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dnsmasq+in%3Atitle))
  - 2.93@master
  - 2.93@release-26.05
  - 2.93@release-26.11

## Affected package maintainers

@fpletz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600887
