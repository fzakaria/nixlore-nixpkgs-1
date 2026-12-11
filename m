From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: APScheduler 3.0.0 through 3.11.3 Unsafe Deserialization via Persistent Job Stores
Date: Fri, 11 Dec 2026 13:59:08 +0000
Message-ID: <600822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600822
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3951)

## [CVE-2026-149782](https://tracker.security.nixos.org/suggestions/by-id/91490) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149782))

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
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
- Modified Privileges Required (MPR): High (H)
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

**APScheduler 3.0.0 through 3.11.3 Unsafe Deserialization via Persistent Job Stores**
APScheduler 3.0.0 through 3.11.3 contains an unsafe deserialization vulnerability that allows attackers to execute code by tampering with persistent job store records. The _reconstitute_job() methods pass stored job_state bytes to pickle.loads() without integrity checks, letting attackers with backend write access insert crafted jobs that run code in scheduler processes.

### References

- [GitHub Security Advisory (GHSA-2r6w-vc63-g3hx)](https://github.com/agronholm/apscheduler/security/advisories/GHSA-2r6w-vc63-g3hx) (`vendor-advisory`)
- https://github.com/agronholm/apscheduler/blob/3.11.3/src/apscheduler/job.py#L296-L304 (`technical-description`)
- https://github.com/agronholm/apscheduler/blob/3.11.3/src/apscheduler/jobstores/redis.py#L130-L131 (`technical-description`)
- https://github.com/agronholm/apscheduler/blob/3.11.3/src/apscheduler/jobstores/mongodb.py#L129-L130 (`technical-description`)
- https://github.com/agronholm/apscheduler/blob/3.11.3/src/apscheduler/jobstores/sqlalchemy.py#L158-L159 (`technical-description`)
- [VulnCheck Advisory: APScheduler 3.0.0 through 3.11.3 Unsafe Deserialization via Persistent Job Stores](https://www.vulncheck.com/advisories/apscheduler-3.0.0-through-3.11.3-unsafe-deserialization-via-persistent-job-stores) (`third-party-advisory`)

## Affected packages

- `python313Packages.apscheduler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.apscheduler+in%3Atitle))
  - 3.11.2@master
  - 3.11.2@release-26.05
  - 3.11.2@release-26.11
- `python314Packages.apscheduler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.apscheduler+in%3Atitle))
  - 3.11.2@master
  - 3.11.2@release-26.05
  - 3.11.2@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600822
