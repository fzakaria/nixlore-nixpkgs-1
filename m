From: "Alexander Bich" <code@quyse.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine: fix for binutils 2.44
Date: Wed, 23 Apr 2025 09:31:23 +0000
Message-ID: <401082.patch.b255b10d3b9d@nixpkgs.nixlore.dev>
In-Reply-To: <401082@nixpkgs.nixlore.dev>
References: <401082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401082/commits/b255b10d3b9da3ac9d3b447b05ee01e7be212941
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/sources.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index d5e34fc625a5..565c2d964d36 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -96,6 +96,13 @@ rec {
     patches = [
       # Also look for root certificates at $NIX_SSL_CERT_FILE
       ./cert-path.patch
+
+      # fix for binutils 2.44 from wine 10.2
+      # see https://github.com/NixOS/nixpkgs/issues/399714
+      (pkgs.fetchpatch {
+        url = "https://gitlab.winehq.org/wine/wine/-/merge_requests/7328.patch";
+        hash = "sha256-cRrLZYdFXBBXGjpjoQeAsKi2K4OyrO146aM14fbMVe0=";
+      })
     ];
 
     updateScript = writeShellScript "update-wine-stable" (''
