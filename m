From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vLLM 0.25.0 before 0.35.0 Resource Limit Bypass via PyNvVideoCodec Pool Lease
Date: Fri, 11 Dec 2026 16:05:23 +0000
Message-ID: <600873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600873
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3963)

## [CVE-2026-149677](https://tracker.security.nixos.org/suggestions/by-id/91744) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149677))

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

**vLLM 0.25.0 before 0.35.0 Resource Limit Bypass via PyNvVideoCodec Pool Lease**
vLLM 0.25.0 before 0.35.0 contains a resource limit bypass in decode_frames_pynvvideocodec() that undercounts GPU IPC memory pool leases for decoded video frames. Unauthenticated attackers can submit video requests with chosen num_frames via media_io_kwargs to consume two to three times the leased GPU memory, causing CUDA out-of-memory failures for concurrent requests.

### References

- [v0.35.0 Release Notes](https://github.com/vllm-project/vllm/releases/tag/v0.35.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-4fjg-j32f-7j47)](https://github.com/vllm-project/vllm/security/advisories/GHSA-4fjg-j32f-7j47) (`vendor-advisory`)
- https://github.com/vllm-project/vllm/commit/5a21c6c853bff525dbaa4cc06596e3c374599f85 (`patch`)
- https://github.com/vllm-project/vllm/blob/v0.34.0/vllm/multimodal/video_decoders/pynvvideocodec.py#L493-L513 (`technical-description`)
- https://github.com/vllm-project/vllm/blob/v0.34.0/vllm/multimodal/video_decoders/pynvvideocodec.py#L598-L612 (`technical-description`)
- [VulnCheck Advisory: vLLM 0.25.0 before 0.35.0 Resource Limit Bypass via PyNvVideoCodec Pool Lease](https://www.vulncheck.com/advisories/vllm-0.25.0-before-0.35.0-resource-limit-bypass-via-pynvvideocodec-pool-lease) (`third-party-advisory`)

## Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle))
  - 0.34.0@master
  - 0.16.0@release-26.05
  - 0.34.0@release-26.11
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle))
  - 0.34.0@master
  - 0.16.0@release-26.05
  - 0.34.0@release-26.11
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle))
  - 0.34.0@master
  - 0.16.0@release-26.05
  - 0.34.0@release-26.11
- `python314Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.vllm+in%3Atitle))
  - 0.34.0@master
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle))
  - 0.34.0@master
  - 0.16.0@release-26.05

## Affected package maintainers

@daniel-fahey, @happysalada, @CertainLach, @LunNova

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600873
