From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openbsd.make-rules: Fix hardcoded /bin/pwd
Date: Tue, 05 Nov 2024 23:41:04 +0000
Message-ID: <353935.patch.97c0dbaf3ed5@nixpkgs.nixlore.dev>
In-Reply-To: <353935@nixpkgs.nixlore.dev>
References: <353935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353935/commits/97c0dbaf3ed565dd0e0bb2de3ce2a04a65de0011
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenBSD loves hardcoding paths to programs.
The only example of this in `bsd.obj.mk` is `/bin/pwd`,
so `substituteInPlace` is fine.

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
index a16448752566..7e8a36ada14b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
@@ -34,6 +34,8 @@ mkDerivation {
     sed -i -E \
       -e 's|/usr/lib|\$\{LIBDIR\}|' \
       share/mk/bsd.prog.mk
+
+    substituteInPlace share/mk/bsd.obj.mk --replace-fail /bin/pwd pwd
   '';
 
   installPhase = ''
