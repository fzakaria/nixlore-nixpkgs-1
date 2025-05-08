From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mutter: Fix gdctl shebang
Date: Thu, 08 May 2025 12:44:21 +0000
Message-ID: <405225.patch.c14154ee3009@nixpkgs.nixlore.dev>
In-Reply-To: <405225@nixpkgs.nixlore.dev>
References: <405225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405225/commits/c14154ee300978b922e52f5334f595efc19795e1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires python with pygobject, and, optionally, argcomplete, for bash completion to work.
---
 pkgs/by-name/mu/mutter/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index deeeb75022d4..03ad81a4612e 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -173,6 +173,12 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXinerama
     libXau
+
+    # for gdctl shebang
+    (python3.withPackages (pp: [
+      pp.pygobject3
+      pp.argcomplete
+    ]))
   ];
 
   postPatch = ''
