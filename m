From: "gbtb" <goodbetterthebeast3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webtunnel: init at 0-unstable-2024-07-06
Date: Wed, 11 Dec 2024 18:53:26 +0000
Message-ID: <364317.patch.af4fb1e898fc@nixpkgs.nixlore.dev>
In-Reply-To: <364317@nixpkgs.nixlore.dev>
References: <364317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364317/commits/af4fb1e898fc30220f66252f0a70b495132cb399
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webtunnel/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/we/webtunnel/package.nix

diff --git a/pkgs/by-name/we/webtunnel/package.nix b/pkgs/by-name/we/webtunnel/package.nix
new file mode 100644
index 000000000000..a0dea74b358f
--- /dev/null
+++ b/pkgs/by-name/we/webtunnel/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+}:
+buildGoModule {
+  pname = "webtunnel";
+  version = "0-unstable-2024-07-06"; # package is not versioned upstream
+  src = fetchFromGitLab {
+    domain = "gitlab.torproject.org";
+    group = "tpo";
+    owner = "anti-censorship/pluggable-transports";
+    repo = "webtunnel";
+    rev = "e64b1b3562f3ab50d06141ecd513a21ec74fe8c6";
+    hash = "sha256-25ZtoCe1bcN6VrSzMfwzT8xSO3xw2qzE4Me3Gi4GbVs=";
+  };
+
+  vendorHash = "sha256-3AAPySLAoMimXUOiy8Ctl+ghG5q+3dWRNGXHpl9nfG0=";
+
+  meta = {
+    description = "Pluggable Transport based on HTTP Upgrade(HTTPT)";
+    homepage = "https://community.torproject.org/relay/setup/webtunnel/";
+    maintainers = [ lib.maintainers.gbtb ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+  };
+
+}
