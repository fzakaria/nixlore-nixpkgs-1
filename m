From: "Alexander Ben Nasrallah" <me@abn.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cockroach-bin: Update licenses
Date: Mon, 19 Aug 2024 09:37:08 +0000
Message-ID: <335770.patch.855b8f7f4957@nixpkgs.nixlore.dev>
In-Reply-To: <335770@nixpkgs.nixlore.dev>
References: <335770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335770/commits/855b8f7f4957f893a822d89025bf4349e0909ce2
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update licenses according to

- https://www.cockroachlabs.com/docs/releases/#licenses and
- https://github.com/cockroachdb/cockroach/blob/master/LICENSE
---
 pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
index 594cdc1a36b2..547cf12508d5 100644
--- a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
+++ b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
@@ -39,7 +39,11 @@ buildFHSEnv {
   meta = with lib; {
     homepage = "https://www.cockroachlabs.com";
     description = "Scalable, survivable, strongly-consistent SQL database";
-    license = licenses.bsl11;
+    license = with licenses; [
+      bsl11
+      mit
+      cockroachdb-community-license
+    ];
     platforms = [ "aarch64-linux" "x86_64-linux" ];
     maintainers = with maintainers; [ rushmorem thoughtpolice neosimsim ];
   };
