From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant 2.9 before 2.12.1 NULL Pointer Dereference via DPP GAS Initial Request
Date: Fri, 11 Dec 2026 13:58:48 +0000
Message-ID: <600816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600816
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3945)

## [CVE-2026-149800](https://tracker.security.nixos.org/suggestions/by-id/91364) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149800))

**7.1 HIGH** | CVSS:4.0/AV:A/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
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
- Modified Attack Vector (MAV): Adjacent (A)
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

**wpa_supplicant 2.9 before 2.12.1 NULL Pointer Dereference via DPP GAS Initial Request**
wpa_supplicant 2.9 before 2.12.1 built with CONFIG_DPP2 contains a NULL pointer dereference in hostapd_dpp_gas_req_handler() that allows unauthenticated attackers to crash the process in AP or P2P group owner mode. Attackers within Wi-Fi range can send a single pre-association Public Action frame carrying a DPP GAS Initial Request to terminate the AP or P2P group and station connectivity.

### References

- https://git.w1.fi/cgit/hostap/tree/src/ap/gas_serv.c?h=hostap_2_12#n1736 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/src/ap/dpp_hostapd.c?h=hostap_2_12#n3131 (`technical-description`)
- https://git.w1.fi/cgit/hostap/tree/wpa_supplicant/ChangeLog?h=hostap_2_12_1 (`release-notes`)
- https://git.w1.fi/cgit/hostap/commit/?id=18fe95a53a8a871922cc4413d8fa325370fcb095 (`patch`)
- https://git.w1.fi/cgit/hostap/commit/?id=371e4459145c45f41488a5b8785936d9d9cb1151 (`patch`)
- [VulnCheck Advisory: wpa_supplicant 2.9 before 2.12.1 NULL Pointer Dereference via DPP GAS Initial Request](https://www.vulncheck.com/advisories/wpa-supplicant-2.9-before-2.12.1-null-pointer-dereference-via-dpp-gas-initial-request) (`third-party-advisory`)

## Affected packages

- `wpa_supplicant` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wpa_supplicant+in%3Atitle))
  - 2.12@master
  - 2.12@release-26.05
  - 2.12@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600816
