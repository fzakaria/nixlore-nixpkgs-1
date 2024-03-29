From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xz: release tarballs contain a backdoor (CVE-2024-3094)
Date: Fri, 29 Mar 2024 18:55:40 +0000
Message-ID: <300057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300057
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Malicious code was discovered in the upstream tarballs of xz, starting with version 5.6.0. Through a series of complex obfuscations, the liblzma build process extracts a prebuilt object file from a disguised test file existing in the source code, which is then used to modify specific functions in the liblzma code. This results in a modified liblzma library that can be used by any software linked against this library, intercepting and modifying the data interaction with this library.

My understanding is that the tarballs Nixpkgs currently downloads from Github *are* compromised. 

References:

* https://access.redhat.com/security/cve/CVE-2024-3094
* https://www.cve.org/CVERecord?id=CVE-2024-3094
* https://nvd.nist.gov/vuln/detail/CVE-2024-3094
* https://www.openwall.com/lists/oss-security/2024/03/29/4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300057
