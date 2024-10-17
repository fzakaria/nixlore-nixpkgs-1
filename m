From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse: mark as known vulnerable
Date: Thu, 17 Oct 2024 14:26:36 +0000
Message-ID: <349293.patch.8b57afd0f346@nixpkgs.nixlore.dev>
In-Reply-To: <349293@nixpkgs.nixlore.dev>
References: <349293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349293/commits/8b57afd0f34695615650c27f83370c7559705338
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no maintenance happening on this package and I can't keep doing
security updates for it, when the build changes on every minor release.

(cherry picked from commit 492050c0d3de26da271439a95d90d4a4faab2b18)
---
 pkgs/servers/web-apps/discourse/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 61bbba583415..46648609255e 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -405,6 +405,9 @@ let
       maintainers = with maintainers; [ talyz ];
       license = licenses.gpl2Plus;
       description = "Discourse is an open source discussion platform";
+      knownVulnerabilities = [
+        "https://meta.discourse.org/t/3-3-2-security-and-maintenance-release/329341/1"
+      ];
     };
 
     passthru = {
