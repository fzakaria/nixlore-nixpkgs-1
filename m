From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bbolt: init at 1.3.8
Date: Mon, 12 Feb 2024 16:17:48 +0000
Message-ID: <288326.patch.c79827f826cb@nixpkgs.nixlore.dev>
In-Reply-To: <288326@nixpkgs.nixlore.dev>
References: <288326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288326/commits/c79827f826cb8b53c8d2f16328751ccafca29e14
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbolt/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/bb/bbolt/package.nix

diff --git a/pkgs/by-name/bb/bbolt/package.nix b/pkgs/by-name/bb/bbolt/package.nix
new file mode 100644
index 000000000000..855699bdcff3
--- /dev/null
+++ b/pkgs/by-name/bb/bbolt/package.nix
@@ -0,0 +1,22 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+buildGoModule rec {
+  pname = "bbolt";
+  version = "1.3.8";
+
+  src = fetchFromGitHub {
+    owner = "etcd-io";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-PMJaBSaviPv/ZdUkgqMRfGTOwkR7OZwJ+fecxsqFTyc=";
+  };
+
+  subPackages = [ "cmd/bbolt" ];
+
+  vendorHash = "sha256-QZcNDGFmEDWivIxGcgM8K4DjpETJmhWpNT7oDlfV2pc=";
+
+  meta = with lib; {
+    homepage = "https://github.com/etcd-io/${pname}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bouk ];
+  };
+}
