From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nftables: patch shebangs in examples
Date: Sat, 12 Dec 2026 12:05:27 +0000
Message-ID: <601297.patch.1babf4a24e91@nixpkgs.nixlore.dev>
In-Reply-To: <601297@nixpkgs.nixlore.dev>
References: <601297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601297/commits/1babf4a24e91e404b420f08a17fcaf5e51ce901f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nftables/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nf/nftables/package.nix b/pkgs/by-name/nf/nftables/package.nix
index ad54c7d7cb53..5958a43f398e 100644
--- a/pkgs/by-name/nf/nftables/package.nix
+++ b/pkgs/by-name/nf/nftables/package.nix
@@ -78,6 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!withDebugSymbols) "--disable-debug"
   ++ lib.optional withXtables "--with-xtables";
 
+  postFixup = ''
+    HOST_PATH=$out/bin patchShebangs --host $out/share/doc/nftables/examples
+  '';
+
   enableParallelBuilding = true;
 
   passthru.tests = {
