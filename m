From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rekor through 1.6.5 Signer Attribution Forgery via Unverified JAR Signature Block
Date: Fri, 11 Dec 2026 13:58:26 +0000
Message-ID: <600811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600811
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3940)

## [CVE-2026-148944](https://tracker.security.nixos.org/suggestions/by-id/90713) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-148944))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Rekor through 1.6.5 Signer Attribution Forgery via Unverified JAR Signature Block**
Sigstore Rekor through 1.6.5 contains an improper signature verification vulnerability in the jar v0.0.1 entry type that records the first META-INF signature block rather than the verified one. Unauthenticated attackers can sign a JAR with their own key and insert a third party's PKCS7 block ahead of it to forge signer attribution in the transparency log.

### References

- https://github.com/sigstore/rekor/pull/3118 (`patch`, `issue-tracking`)
- https://github.com/sigstore/rekor/blob/v1.6.5/pkg/types/jar/v0.0.1/entry.go#L244-L260 (`technical-description`)
- https://github.com/sigstore/rekor/blob/v1.6.5/pkg/types/jar/v0.0.1/entry.go#L353-L381 (`technical-description`)
- [VulnCheck Advisory: Rekor through 1.6.5 Signer Attribution Forgery via Unverified JAR Signature Block](https://www.vulncheck.com/advisories/rekor-through-1.6.5-signer-attribution-forgery-via-unverified-jar-signature-block) (`third-party-advisory`)

## Affected packages

- `rekor-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rekor-cli+in%3Atitle))
  - 1.6.5@master
  - 1.5.4@release-26.05
  - 1.6.5@release-26.11
- `rekor-server` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rekor-server+in%3Atitle))
  - 1.6.5@master
  - 1.5.4@release-26.05
  - 1.6.5@release-26.11

## Affected package maintainers

@06kellyjac, @developer-guy, @LeSuisse

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600811
