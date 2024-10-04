From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parpd: init 2.3.0
Date: Fri, 04 Oct 2024 12:12:51 +0000
Message-ID: <346418.patch.b84c307eb05f@nixpkgs.nixlore.dev>
In-Reply-To: <346418@nixpkgs.nixlore.dev>
References: <346418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346418/commits/b84c307eb05fdae2c4f22570c924864afa0fe76c
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parpd/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/pa/parpd/package.nix

diff --git a/pkgs/by-name/pa/parpd/package.nix b/pkgs/by-name/pa/parpd/package.nix
new file mode 100644
index 000000000000..777c5e72fe6d
--- /dev/null
+++ b/pkgs/by-name/pa/parpd/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "parpd";
+  version = "2.3.0";
+
+  src = fetchFromGitHub {
+    owner = "NetworkConfiguration";
+    repo = "parpd";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-6qmoAW9jm7xMRHZUMQLpe0N+UeVnQP8dC4+Iq+d5Eaw=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://roy.marples.name/projects/parpd";
+    changelog = "https://github.com/NetworkConfiguration/parpd/releases/tag/v${finalAttrs.version}";
+    description = "Proxy ARP Daemon that complies with RFC 1027";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd2;
+    mainProgram = "parpd";
+  };
+})
