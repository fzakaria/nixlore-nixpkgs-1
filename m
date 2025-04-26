From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: mark as insecure
Date: Sat, 26 Apr 2025 10:00:47 +0000
Message-ID: <401990.patch.5408a44c6d11@nixpkgs.nixlore.dev>
In-Reply-To: <401990@nixpkgs.nixlore.dev>
References: <401990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401990/commits/5408a44c6d115aa65866224f6409e7b02b0f5eae
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the request of package maintainer @Bot-wxt1221.

Package affected by an yet-undisclosed but credible LPE vulnerability,
marking as insecure.

See https://github.com/clash-verge-rev/clash-verge-rev/issues/3428
---
 pkgs/by-name/cl/clash-verge-rev/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 4f0b282a7982..fd5eec1ac7cd 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -80,6 +80,9 @@ let
       bot-wxt1221
     ];
     platforms = lib.platforms.linux;
+    knownVulnerabilities = [
+      "https://github.com/clash-verge-rev/clash-verge-rev/issues/3428"
+    ];
   };
 in
 stdenv.mkDerivation {
