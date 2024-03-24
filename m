From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] avahi: apply patch for CVE-2023-38473
Date: Sun, 24 Mar 2024 08:46:08 +0000
Message-ID: <298573.patch.a5d4a93e95c0@nixpkgs.nixlore.dev>
In-Reply-To: <298573@nixpkgs.nixlore.dev>
References: <298573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298573/commits/a5d4a93e95c0f2aa1104bdf9c8e5b4c98c6b145c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As no release appears to be imminent...
https://github.com/lathiat/avahi/issues/503

(cherry picked from commit 73ff1fc601308d78b45759bc632aa69d2603f562)
---
 pkgs/development/libraries/avahi/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
index 772650bd3a8a..7fb9abf04979 100644
--- a/pkgs/development/libraries/avahi/default.nix
+++ b/pkgs/development/libraries/avahi/default.nix
@@ -51,6 +51,13 @@ stdenv.mkDerivation rec {
       url = "https://github.com/lathiat/avahi/commit/a2696da2f2c50ac43b6c4903f72290d5c3fa9f6f.patch";
       sha256 = "sha256-BEYFGCnQngp+OpiKIY/oaKygX7isAnxJpUPCUvg+efc=";
     })
+    # CVE-2023-38473
+    # https://github.com/lathiat/avahi/pull/486
+    (fetchpatch {
+      name = "CVE-2023-38473.patch";
+      url = "https://github.com/lathiat/avahi/commit/b448c9f771bada14ae8de175695a9729f8646797.patch";
+      sha256 = "sha256-/ZVhsBkf70vjDWWG5KXxvGXIpLOZUXdRkn3413iSlnI=";
+    })
   ];
 
   depsBuildBuild = [
