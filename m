From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqldef: 0.17.20 -> 0.17.23
Date: Tue, 29 Oct 2024 03:59:11 +0000
Message-ID: <352019.patch.7d31a0adba02@nixpkgs.nixlore.dev>
In-Reply-To: <352019@nixpkgs.nixlore.dev>
References: <352019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352019/commits/7d31a0adba02e7229f769c202508a80535d1e8da
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqldef/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sq/sqldef/package.nix b/pkgs/by-name/sq/sqldef/package.nix
index 0ace1d81a2a5..b5efa10f1fc6 100644
--- a/pkgs/by-name/sq/sqldef/package.nix
+++ b/pkgs/by-name/sq/sqldef/package.nix
@@ -2,29 +2,29 @@
 
 buildGoModule rec {
   pname = "sqldef";
-  version = "0.17.20";
+  version = "0.17.23";
 
   src = fetchFromGitHub {
-    owner = "k0kubun";
+    owner = "sqldef";
     repo = "sqldef";
     rev = "v${version}";
-    hash = "sha256-r175nhzPLoU4CBjEiktsQIuQTgRJ64uW1MhDKHEDR+4=";
+    hash = "sha256-hknfPVOtxs2Hv4GrbIM1tyrmJHWnK86qdD1FQUmpk10=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-reYZUuZTNeNFrbrDQPVXwx+UuBGdEmTdSowbneZc/No=";
+  vendorHash = "sha256-N9+theiJnDP8Nbe0pcEPpjYcy2YVyueF8Q2bdLCCbEc=";
 
   ldflags = [ "-s" "-w" "-X main.version=${version}" ];
 
   # The test requires a running database
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Idempotent SQL schema management tool";
-    license = with licenses; [ mit /* for everything except parser */ asl20 /* for parser */ ];
-    homepage = "https://github.com/k0kubun/sqldef";
-    changelog = "https://github.com/k0kubun/sqldef/blob/v${version}/CHANGELOG.md";
-    maintainers = with maintainers; [ kgtkr ];
+    license = with lib.licenses; [ mit /* for everything except parser */ asl20 /* for parser */ ];
+    homepage = "https://github.com/sqldef/sqldef";
+    changelog = "https://github.com/sqldef/sqldef/blob/v${version}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ kgtkr ];
   };
 }
