From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nftables: enable parallel building
Date: Fri, 04 Oct 2024 05:53:42 +0000
Message-ID: <346345.patch.32b9a2444b53@nixpkgs.nixlore.dev>
In-Reply-To: <346345@nixpkgs.nixlore.dev>
References: <346345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346345/commits/32b9a2444b53fb31cdb9350982c018936898b27e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nftables/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index 83ee5d3fbcbb..afdd009a8883 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional (!withDebugSymbols) "--disable-debug"
     ++ lib.optional withXtables "--with-xtables";
 
+  enableParallelBuilding = true;
+
   passthru.tests = {
     inherit (nixosTests) firewall-nftables;
     lxd-nftables = nixosTests.lxd.nftables;
