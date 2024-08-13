From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spral: ignore tests which timeout on hydra
Date: Tue, 13 Aug 2024 13:19:41 +0000
Message-ID: <334387.patch.6f17e46a963d@nixpkgs.nixlore.dev>
In-Reply-To: <334387@nixpkgs.nixlore.dev>
References: <334387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334387/commits/6f17e46a963dbfc7d0196869cb1dc451c9842747
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spral/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sp/spral/package.nix b/pkgs/by-name/sp/spral/package.nix
index 720f0137338b..9e6b88900ca6 100644
--- a/pkgs/by-name/sp/spral/package.nix
+++ b/pkgs/by-name/sp/spral/package.nix
@@ -29,6 +29,12 @@ stdenv.mkDerivation rec {
       substituteInPlace tests/meson.build --replace-fail \
         "subdir('ssids')" \
         ""
+
+      # Skipped tests: ssmfet & ssmfet_c
+      # those timeout after 300s on hydra, even if they are fine in <1s on my machines
+      substituteInPlace tests/meson.build --replace-fail \
+        "subdir('ssmfe')" \
+        ""
     ''
     + lib.optionalString stdenv.isDarwin ''
       # Skipped test: lsmrt, segfault
