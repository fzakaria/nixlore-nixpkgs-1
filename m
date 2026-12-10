From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] libtpms: 0.10.2-unstable-2026-05-06 -> 0.10.3-unstable-2026-12-04
Date: Thu, 10 Dec 2026 21:06:06 +0000
Message-ID: <600497.patch.d3a78c7b7c14@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/d3a78c7b7c14e620755a1fa738f9f1e61832070f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210606.gQpg5jgbz9GzML9CB4jwB6IgUPHt4Y9PsfshFH_BBMM@z>

diff: https://github.com/stefanberger/libtpms/compare/521c51073fe6f7c56023db78e56961fcaf7906e8...49284ed738df59ef25716a084d57e9d97c4a2702

necessary for the latest commits on swtpm master.
---
 pkgs/by-name/li/libtpms/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/libtpms/package.nix b/pkgs/by-name/li/libtpms/package.nix
index 5776681f505c..b05023f18c29 100644
--- a/pkgs/by-name/li/libtpms/package.nix
+++ b/pkgs/by-name/li/libtpms/package.nix
@@ -12,25 +12,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtpms";
-  version = "0.10.2-unstable-2026-05-06";
+  version = "0.10.3-unstable-2026-12-04";
 
   src = fetchFromGitHub {
     owner = "stefanberger";
     repo = "libtpms";
-    rev = "521c51073fe6f7c56023db78e56961fcaf7906e8";
-    hash = "sha256-wCipOOr3LnLq1NqDtxw6hq0VTyniDwp18vBxyET/WGM=";
+    rev = "49284ed738df59ef25716a084d57e9d97c4a2702";
+    hash = "sha256-C9huz5Hj9pKnAZsqPjcSI9q0/gYYvVcg4cC6Cgkn0rg=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/stefanberger/libtpms/commit/2d9b00c4e42677cd0a9b67344f4d873ddc409a21.patch?full_index=1";
-      hash = "sha256-MVHy0sdg8ywKzu9M4ueRjH786uXQK8al21k8f+mAdR0=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
