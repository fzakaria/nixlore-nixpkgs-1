From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/pretix: increase memory to 2 GiB
Date: Fri, 30 May 2025 16:05:49 +0000
Message-ID: <412394.patch.d83926c86c49@nixpkgs.nixlore.dev>
In-Reply-To: <412394@nixpkgs.nixlore.dev>
References: <412394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412394/commits/d83926c86c49ec602a8cda07f4fd5389af56880c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the test I noticed that journald said it was under memory pressure
and the test progress slowed to a crawl.
---
 nixos/tests/web-apps/pretix.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/web-apps/pretix.nix b/nixos/tests/web-apps/pretix.nix
index ac89a7b3fec3..f99bb8733547 100644
--- a/nixos/tests/web-apps/pretix.nix
+++ b/nixos/tests/web-apps/pretix.nix
@@ -10,6 +10,8 @@
 
   nodes = {
     pretix = {
+      virtualisation.memorySize = 2048;
+
       networking.extraHosts = ''
         127.0.0.1 tickets.local
       '';
