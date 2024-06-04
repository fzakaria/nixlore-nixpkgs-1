From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lprint: Add enableExperimental parameter
Date: Tue, 04 Jun 2024 14:51:13 +0000
Message-ID: <317213.patch.01be5398056e@nixpkgs.nixlore.dev>
In-Reply-To: <317213@nixpkgs.nixlore.dev>
References: <317213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317213/commits/01be5398056ea334c7c5eec1ee5c97204fee3f85
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lprint/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lp/lprint/package.nix b/pkgs/by-name/lp/lprint/package.nix
index 84e80560b8b6..8b10f9f03e16 100644
--- a/pkgs/by-name/lp/lprint/package.nix
+++ b/pkgs/by-name/lp/lprint/package.nix
@@ -5,6 +5,8 @@
   pappl,
   cups,
   pkg-config,
+  # Enables support for untested printers. It makes sense to default this to true, as it's unlikely to result in any issues
+  enableExperimental ? true,
 }:
 
 stdenv.mkDerivation rec {
@@ -32,6 +34,8 @@ stdenv.mkDerivation rec {
     cups
   ];
 
+  configureFlags = lib.optional enableExperimental "--enable-experimental";
+
   doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/lprint --help
