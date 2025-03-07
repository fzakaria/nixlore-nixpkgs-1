From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freebsd: add patch for _PATH_LOCALE default value
Date: Fri, 07 Mar 2025 05:56:31 +0000
Message-ID: <387804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387804
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that locales weren't working correctly under sudo on nixbsd, and tracked this to the fact that the PATH_LOCALE environment variable is accessed through secure_getenv(), which returns NULL if it detects elevated privileges. This was my best attempt at making it work regardless.

This is a somewhat dangerous change, as it breaks locales on non-NixBSD FreeBSD systems. I'm hoping this PR can serve as an RFC.

Proposed alternatives:

- Change secure_getenv to getenv (unclear security ramifications)
- Symlink /usr/share/locale on NixBSD (unprecedented on NixOS)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/387804
base-commit: 479aa3cd44154fc07629dc78507cd002a80a9d40
