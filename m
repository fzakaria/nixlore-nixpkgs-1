From: "TudbuT" <forge-public@mail.tudbut.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spl: init at v0.3.2
Date: Fri, 06 Sep 2024 22:07:03 +0000
Message-ID: <340203.patch.b4cc989874b7@nixpkgs.nixlore.dev>
In-Reply-To: <340203@nixpkgs.nixlore.dev>
References: <340203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340203/commits/b4cc989874b7bc35e98458c66eaae7a50bc06867
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.tudbut.de/tudbut/spl - a scripting language
---
 pkgs/by-name/sp/spl/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/sp/spl/package.nix

diff --git a/pkgs/by-name/sp/spl/package.nix b/pkgs/by-name/sp/spl/package.nix
new file mode 100644
index 000000000000..60204b378ae4
--- /dev/null
+++ b/pkgs/by-name/sp/spl/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchgit,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "spl";
+  version = "0.3.2";
+  src = fetchgit {
+    url = "https://git.tudbut.de/tudbut/spl";
+    rev = "v${version}";
+    hash = "sha256-thTKM07EtgAVvjpIx8pVssTmN0jPK/OrPYhRfwp7T+U=";
+  };
+
+  cargoHash = "sha256-7MYwWA3F7uJewmBRR0iQD4iXJZokHqIt9Q9dMoj6JVs=";
+
+  meta = {
+    description = "Simple, concise, concatenative scripting language";
+    homepage = "https://git.tudbut.de/tudbut/spl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tudbut ];
+    mainProgram = "spl";
+  };
+}
