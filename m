From: "Deekahy" <Lennart.Diego.Kahn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copycat: init at 001
Date: Fri, 06 Sep 2024 14:21:41 +0000
Message-ID: <340103.patch.77e5223ffa4a@nixpkgs.nixlore.dev>
In-Reply-To: <340103@nixpkgs.nixlore.dev>
References: <340103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340103/commits/77e5223ffa4a3f4f91a17c3023ad56d477a4b291
X-GitHub-Login: DeeKahy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copycat/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/co/copycat/package.nix

diff --git a/pkgs/by-name/co/copycat/package.nix b/pkgs/by-name/co/copycat/package.nix
new file mode 100644
index 000000000000..59b36bda1974
--- /dev/null
+++ b/pkgs/by-name/co/copycat/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ccat";
+  version = "001";
+
+  src = fetchFromGitHub {
+    owner = "DeeKahy";
+    repo = "CopyCat";
+    rev = "refs/tags/${version}";
+    hash = "sha256-zllxQifRMNEMa3RO5WKrwGAUf1xQg6YrQBzIHzy43F0=";
+  };
+
+  cargoHash = "sha256-LYVhvq5l+PCZXW+elWi3zZFxLekgPn+plo4dybbLK9g=";
+
+  meta = {
+    description = "Utility to copy project tree contents to clipboard";
+    homepage = "https://github.com/DeeKahy/CopyCat";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.deekahy ];
+    mainProgram = "ccat";
+  };
+}
