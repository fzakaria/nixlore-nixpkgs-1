From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] harfbuzz: disable pie hardening flag on darwin
Date: Sun, 23 Jun 2024 16:13:25 +0000
Message-ID: <321994.patch.402895a79f37@nixpkgs.nixlore.dev>
In-Reply-To: <321994@nixpkgs.nixlore.dev>
References: <321994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321994/commits/402895a79f371f6427e4efb1a19ce3c0ec9a1f3b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/harfbuzz/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index 657ea82f0b85..d55fbc94032e 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace '#pragma GCC diagnostic error   "-Wcast-align"' ""
   '';
 
+  hardeningDisable = lib.optionals stdenv.isDarwin [
+    "pie"
+  ];
+
   outputs = [ "out" "dev" "devdoc" ];
   outputBin = "dev";
 
