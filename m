From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] timescaledb-parallel-copy: remove lib
Date: Fri, 21 Feb 2025 14:31:37 +0000
Message-ID: <383957.patch.0aec71b4f131@nixpkgs.nixlore.dev>
In-Reply-To: <383957@nixpkgs.nixlore.dev>
References: <383957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383957/commits/0aec71b4f131eab7f228137c3a44e07643ad9436
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ti/timescaledb-parallel-copy/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ti/timescaledb-parallel-copy/package.nix b/pkgs/by-name/ti/timescaledb-parallel-copy/package.nix
index 9d855cbff76e..deadaced8f6e 100644
--- a/pkgs/by-name/ti/timescaledb-parallel-copy/package.nix
+++ b/pkgs/by-name/ti/timescaledb-parallel-copy/package.nix
@@ -10,18 +10,18 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "timescale";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-HxaGKJnLZjPPJXoccAx0XUsCrZiG09c40zeSbHYXm04=";
+    repo = "timescaledb-parallel-copy";
+    tag = "v${version}";
+    hash = "sha256-HxaGKJnLZjPPJXoccAx0XUsCrZiG09c40zeSbHYXm04=";
   };
 
   vendorHash = "sha256-muxtr80EjnRoHG/TCEQwrBwlnARsfqWoYlR0HavMe6U=";
 
-  meta = with lib; {
+  meta = {
     description = "Bulk, parallel insert of CSV records into PostgreSQL";
     mainProgram = "timescaledb-parallel-copy";
     homepage = "https://github.com/timescale/timescaledb-parallel-copy";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ thoughtpolice ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ thoughtpolice ];
   };
 }
