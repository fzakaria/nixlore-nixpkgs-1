From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flclash: mark as insecure
Date: Mon, 28 Apr 2025 11:33:01 +0000
Message-ID: <402511.patch.05f26f8f07ef@nixpkgs.nixlore.dev>
In-Reply-To: <402511@nixpkgs.nixlore.dev>
References: <402511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402511/commits/05f26f8f07ef5120f0a71d81a52ec68798e25491
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flclash/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
index dc0b1d6052d0..cc41cd6a2913 100644
--- a/pkgs/by-name/fl/flclash/package.nix
+++ b/pkgs/by-name/fl/flclash/package.nix
@@ -110,5 +110,8 @@ flutter329.buildFlutterApplication {
   meta = metaCommon // {
     mainProgram = "FlClash";
     platforms = lib.platforms.linux;
+    knownVulnerabilities = [
+      "https://github.com/chen08209/FlClash/issues/1131"
+    ];
   };
 }
