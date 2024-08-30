From: "Philipp Schuster" <phip1611@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-timelogs: init at 0.3.0
Date: Fri, 30 Aug 2024 14:55:13 +0000
Message-ID: <338418.patch.3e1774a4c91d@nixpkgs.nixlore.dev>
In-Reply-To: <338418@nixpkgs.nixlore.dev>
References: <338418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338418/commits/3e1774a4c91d29701853131b2e7ee89e279e9f8d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inits the `gitlab-timelogs` CLI utility written in Rust.

(cherry picked from commit dbc32e11185b4041f99c6d66f43d517b11aed3e9)
---
 pkgs/by-name/gi/gitlab-timelogs/package.nix | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitlab-timelogs/package.nix

diff --git a/pkgs/by-name/gi/gitlab-timelogs/package.nix b/pkgs/by-name/gi/gitlab-timelogs/package.nix
new file mode 100644
index 000000000000..4a7778ab95bc
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-timelogs/package.nix
@@ -0,0 +1,48 @@
+{
+  darwin,
+  fetchCrate,
+  iconv,
+  lib,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gitlab-timelogs";
+  version = "0.3.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-n+Jvm4RqHkXIeQcY55iOEBgwvbr77vLMhqxXgdau5MQ=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.SystemConfiguration
+      iconv
+    ];
+
+  cargoHash = "sha256-REE7DWY0l4TTDTwWFWVr3Zk/oLQlOjrbFEWSFUlBEig=";
+
+  meta = {
+    description = " CLI utility to support you with your time logs in GitLab";
+    mainProgram = "gitlab-timelogs";
+    longDescription = ''
+      CLI utility to support you with your time logs in GitLab.
+
+      gitlab-timelogs is not associated with the official GitLab project!
+    '';
+    homepage = "https://github.com/phip1611/gitlab-timelogs";
+    changelog = "https://github.com/phip1611/gitlab-timelogs/blob/v${version}/CHANGELOG.md";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [
+      blitz
+      phip1611
+    ];
+  };
+}
