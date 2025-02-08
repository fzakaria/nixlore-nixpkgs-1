From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peertube: don't check for broken symlinks
Date: Sat, 08 Feb 2025 03:43:40 +0000
Message-ID: <380275.patch.bd01ca1647f5@nixpkgs.nixlore.dev>
In-Reply-To: <380275@nixpkgs.nixlore.dev>
References: <380275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380275/commits/bd01ca1647f587adf67574556e95f1f65082414f
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/peertube/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index 3b52900577af..a43d959baff1 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -77,6 +77,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-x5qFCprn8q0xC88HudLV7W53X1Nkbz3F52RMp2PxIu8=";
   };
 
+  # There are broken symlinks in the node_modules
+  dontCheckForBrokenSymlinks = true;
+
   outputs = [
     "out"
     "cli"
