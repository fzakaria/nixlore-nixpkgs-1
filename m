From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse: mark as known vulnerable
Date: Thu, 17 Oct 2024 00:33:30 +0000
Message-ID: <349172.patch.492050c0d3de@nixpkgs.nixlore.dev>
In-Reply-To: <349172@nixpkgs.nixlore.dev>
References: <349172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349172/commits/492050c0d3de26da271439a95d90d4a4faab2b18
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no maintenance happening on this package and I can't keep doing
security updates for it, when the build changes on every minor release.
---
 pkgs/servers/web-apps/discourse/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 73810fa1395e..6fb6aa9223f1 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -406,6 +406,9 @@ let
       maintainers = with maintainers; [ talyz ];
       license = licenses.gpl2Plus;
       description = "Discourse is an open source discussion platform";
+      knownVulnerabilities = [
+        "https://meta.discourse.org/t/3-3-2-security-and-maintenance-release/329341/1"
+      ];
     };
 
     passthru = {
