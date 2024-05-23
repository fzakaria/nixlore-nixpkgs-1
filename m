From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kea: make ctrl-agent want network-online.target
Date: Thu, 23 May 2024 08:37:59 +0000
Message-ID: <313922.patch.e5e351f2243f@nixpkgs.nixlore.dev>
In-Reply-To: <313922@nixpkgs.nixlore.dev>
References: <313922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313922/commits/e5e351f2243f15f38e46fc0653045a438e2da2e3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it wants to run after it, it needs to want it for it to be there.

(cherry picked from commit 5d515c373e8dd2db5e3087a3cf56d961fb8f1d87)
---
 nixos/modules/services/networking/kea.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
index 66173c145d16..11add600b66f 100644
--- a/nixos/modules/services/networking/kea.nix
+++ b/nixos/modules/services/networking/kea.nix
@@ -278,6 +278,9 @@ in
         "https://kea.readthedocs.io/en/kea-${package.version}/arm/agent.html"
       ];
 
+      wants = [
+        "network-online.target"
+      ];
       after = [
         "network-online.target"
         "time-sync.target"
