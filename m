From: "NiklasVousten" <24965952+NiklasVousten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] crab-hole: init at 0.1.10
Date: Fri, 13 Sep 2024 14:42:07 +0000
Message-ID: <341598.patch.a50c9800bc77@nixpkgs.nixlore.dev>
In-Reply-To: <341598@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598/commits/a50c9800bc7759ef363f8516263895e323048fb5
X-GitHub-Login: NiklasVousten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crab-hole/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/cr/crab-hole/package.nix

diff --git a/pkgs/by-name/cr/crab-hole/package.nix b/pkgs/by-name/cr/crab-hole/package.nix
new file mode 100644
index 000000000000..0ad403277bb4
--- /dev/null
+++ b/pkgs/by-name/cr/crab-hole/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "crab-hole";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "LuckyTurtleDev";
+    repo = "crab-hole";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-OyZ+GkWU+OMnS6X7yk7H1e1MzfQQQkhOkoxUmWn6k7I=";
+  };
+
+  cargoHash = "sha256-NeVCGN2ZIyrufa3geO8bbwV7ncenguftnr5SClRZLi8=";
+
+  meta = {
+    description = "Pi-Hole clone written in Rust using Hickory DNS";
+    homepage = "https://github.com/LuckyTurtleDev/crab-hole";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "crab-hole";
+    maintainers = [
+      lib.maintainers.NiklasVousten
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
