From: "renesat" <self@renesat.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puffin: init at 1.7.1
Date: Sat, 10 Aug 2024 00:56:45 +0000
Message-ID: <333574.patch.9bf46703f8ac@nixpkgs.nixlore.dev>
In-Reply-To: <333574@nixpkgs.nixlore.dev>
References: <333574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333574/commits/9bf46703f8acb23a60f5d018e33588facb599d6b
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/puffin/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/pu/puffin/package.nix

diff --git a/pkgs/by-name/pu/puffin/package.nix b/pkgs/by-name/pu/puffin/package.nix
new file mode 100644
index 000000000000..ac3959e111c4
--- /dev/null
+++ b/pkgs/by-name/pu/puffin/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule rec {
+  pname = "puffin";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "siddhantac";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-5lglIiVOsxnMbeR/E3O5TaMtoR5DJACWjStE4d7hDao=";
+  };
+
+  vendorHash = "sha256-ZxAqR3D5VUtbntktrpnywPG3m9rq1utO4fdum0Qe6TU=";
+
+  meta = {
+    description = "Beautiful terminal dashboard for hledger";
+    homepage = "https://github.com/siddhantac/puffin";
+    license = lib.licenses.mit;
+    mainProgram = "puffin";
+    maintainers = with lib.maintainers; [ renesat ];
+  };
+}
