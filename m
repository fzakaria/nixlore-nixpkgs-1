From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zookeeper: mark with knownVulnerabilities
Date: Tue, 26 Mar 2024 20:15:36 +0000
Message-ID: <299292.patch.84f1bf6fca55@nixpkgs.nixlore.dev>
In-Reply-To: <299292@nixpkgs.nixlore.dev>
References: <299292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299292/commits/84f1bf6fca5500d90b778c4c54dc67eca96d1827
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #295992.

Upstream support has ended for the 3.7.x branch and we cannot
attempt to backport the patch because it is a binary package.
---
 pkgs/servers/zookeeper/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/zookeeper/default.nix b/pkgs/servers/zookeeper/default.nix
index 6590f10fbb8c..f9c1104793a9 100644
--- a/pkgs/servers/zookeeper/default.nix
+++ b/pkgs/servers/zookeeper/default.nix
@@ -50,5 +50,8 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ nathan-gs pradeepchhetri ztzg ];
     platforms = platforms.unix;
+    knownVulnerabilities = [
+      "CVE-2024-23944"
+    ];
   };
 }
