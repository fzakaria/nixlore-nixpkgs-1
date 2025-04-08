From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse: mark vulnerable
Date: Tue, 08 Apr 2025 21:14:52 +0000
Message-ID: <397220.patch.e795159dc2f8@nixpkgs.nixlore.dev>
In-Reply-To: <397220@nixpkgs.nixlore.dev>
References: <397220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397220/commits/e795159dc2f85628ff3a61fbfb67f10076757de3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 3.3.3, 3.3.4 and 3.4.2 releases shipped with security fixues.

We will not backport newer Discourse versions to NixOS 24.11. If you are
affected consider migrating to NixOS Unstable or 25.05 once available.
---
 pkgs/servers/web-apps/discourse/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 9b0e635d9ba8..d63236129d1c 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -444,6 +444,12 @@ let
       maintainers = with maintainers; [ talyz ];
       license = licenses.gpl2Plus;
       description = "Discourse is an open source discussion platform";
+      knownVulnerabilities = [
+        "Various security issues were fixed in newer releases that cannot be backported to NixOS 24.11."
+        "https://meta.discourse.org/t/3-3-3-security-and-maintenance-release/343239"
+        "https://meta.discourse.org/t/3-3-4-security-and-maintenance-release/349301"
+        "https://meta.discourse.org/t/3-4-2-security-and-bug-fix-release/358152"
+      ];
     };
 
     passthru = {
