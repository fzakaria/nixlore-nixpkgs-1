From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spider: init at 2.33.11
Date: Fri, 14 Mar 2025 14:50:06 +0000
Message-ID: <389848.patch.86e400b0d2b9@nixpkgs.nixlore.dev>
In-Reply-To: <389848@nixpkgs.nixlore.dev>
References: <389848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389848/commits/86e400b0d2b99ad50bde107fa595f837172a30a1
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spider/package.nix | 87 ++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/sp/spider/package.nix

diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
new file mode 100644
index 000000000000..f75896e4493d
--- /dev/null
+++ b/pkgs/by-name/sp/spider/package.nix
@@ -0,0 +1,87 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rust-jemalloc-sys,
+  rustPlatform,
+  sqlite,
+  stdenv,
+  versionCheckHook,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "spider";
+  version = "2.33.11";
+
+  src = fetchFromGitHub {
+    owner = "spider-rs";
+    repo = "spider";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wrtkBqq1wJWg+0K4+PILPdMQe1AFOhJ1dJHvwq2irQo=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-QxfnpiGHYYk8v0rR/eE6KHW1KdZQGuJPz1jGwtl27rs=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    openssl
+    rust-jemalloc-sys
+    sqlite
+    zstd
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  checkFlags =
+    [
+      # Sandbox limitation: no network or io_uring
+      "--skip=website::crawl"
+      "--skip=website::scrape"
+      "--skip=website::test_crawl_subdomains"
+      "--skip=website::test_crawl_tld"
+      "--skip=website::test_respect_robots_txt"
+      "--skip=page::parse_links"
+      "--skip=page::test_status_code"
+      "--skip=pdl_is_fresh"
+      "--skip=verify_revision_available"
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      # Sandbox limitation: attempted to create a NULL object
+      "--skip=website::test_link_duplicates"
+      "--skip=website::not_crawl_blacklist"
+      "--skip=website::test_crawl_budget"
+      "--skip=website::test_crawl_subscription"
+      "--skip=website::Website::subscribe_guard"
+      "--skip=website::Website::subscribe"
+    ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/spider-rs/spider/releases/tag/v${finalAttrs.version}";
+    description = "Web crawler and scraper, building blocks for data curation workloads";
+    homepage = "https://github.com/spider-rs/spider";
+    license = lib.licenses.mit;
+    mainProgram = "spider";
+    maintainers = with lib.maintainers; [
+      j-mendez
+      KSJ2000
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
