From: "Matthias Queitsch" <matthias.queitsch@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bdt: init 0.18.0
Date: Thu, 21 Mar 2024 18:02:29 +0000
Message-ID: <297786.patch.f6d41588d762@nixpkgs.nixlore.dev>
In-Reply-To: <297786@nixpkgs.nixlore.dev>
References: <297786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297786/commits/f6d41588d762174672ad0b1e01a7b79ef4fa2610
X-GitHub-Login: matthias-Q
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bd/bdt/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/bd/bdt/package.nix

diff --git a/pkgs/by-name/bd/bdt/package.nix b/pkgs/by-name/bd/bdt/package.nix
new file mode 100644
index 000000000000..d1413de83e41
--- /dev/null
+++ b/pkgs/by-name/bd/bdt/package.nix
@@ -0,0 +1,25 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "bdt";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "datafusion-contrib";
+    repo = "bdt";
+    rev = "5c6730a8e3cd43c7847aef76b499197730cded58";
+    hash = "sha256-gUKsJwbpMPSO+KPqyJRodrRLjUpTh/y6C2xhrgvJFKk=";
+  };
+
+  cargoHash = "sha256-4KrFhchoIB2N89m7HrL0xj2Z+u/6/6Onxa2wIAX18Io=";
+
+  meta = {
+    description = "boring data tool. A CLI tool to query parquet, json and avro files";
+    homepage = "https://github.com/datafusion-contrib/bdt";
+    license = lib.licenses.asl20;
+    mainProgram = "bdt";
+    maintainers = [];
+  };
+}
