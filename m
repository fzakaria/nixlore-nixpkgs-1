From: "Markus Zoppelt" <markus@zoppelt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] portfolio_rs: init at 0.6.0
Date: Sat, 05 Jul 2025 13:42:14 +0000
Message-ID: <422709.patch.8fcdda901ef7@nixpkgs.nixlore.dev>
In-Reply-To: <422709@nixpkgs.nixlore.dev>
References: <422709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422709/commits/8fcdda901ef7687507e81564c671c52631da939c
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <me@aleksana.moe>
---
 pkgs/by-name/po/portfolio_rs/package.nix | 40 ++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/po/portfolio_rs/package.nix

diff --git a/pkgs/by-name/po/portfolio_rs/package.nix b/pkgs/by-name/po/portfolio_rs/package.nix
new file mode 100644
index 000000000000..c322f0d49b21
--- /dev/null
+++ b/pkgs/by-name/po/portfolio_rs/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "portfolio_rs";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "MarkusZoppelt";
+    repo = "portfolio_rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WCz41eJciYwvljiyg5MESiz4eUXBpot7+j81PPyG+fY=";
+  };
+
+  cargoHash = "sha256-s+/IaajmdKu49nQ49RdjudgKW9KdAix0Ryj+N+wnuZU=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  # Skip network-dependent tests during build
+  checkFlags = [
+    "--skip=test_get_quote_name"
+    "--skip=test_get_quote_price"
+    "--skip=test_get_historic_price"
+    "--skip=test_handle_position"
+    "--skip=test_get_historic_total_value"
+  ];
+
+  meta = {
+    description = "Command line tool for managing financial investment portfolios.";
+    homepage = "https://github.com/MarkusZoppelt/portfolio_rs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MarkusZoppelt ];
+  };
+})
