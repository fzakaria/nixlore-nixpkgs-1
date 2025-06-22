From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] renode-unstable: init at 1.16.0-unstable-2025-08-08
Date: Sun, 22 Jun 2025 23:04:09 +0000
Message-ID: <419116.patch.0421dbf59479@nixpkgs.nixlore.dev>
In-Reply-To: <419116@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116/commits/0421dbf594796a87ef47bb0fe58287034ff4470c
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-unstable/package.nix | 32 +++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/re/renode-unstable/package.nix

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
new file mode 100644
index 000000000000..d778a7c00fa8
--- /dev/null
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -0,0 +1,32 @@
+{
+  fetchFromGitHub,
+  nix-update-script,
+  renode,
+  ...
+}:
+renode.overrideAttrs (old: rec {
+  pname = "renode-unstable";
+  version = "1.16.0-unstable-2025-08-08";
+
+  src = fetchFromGitHub {
+    owner = "renode";
+    repo = "renode";
+    rev = "194d90650a9337a05cd81e8855474773d23d4396";
+    hash = "sha256-oRtbjup5RKbVzKMTa0yiY1gGhDqUrQ4N3SgwQ7lm8Ho=";
+    fetchSubmodules = true;
+  };
+
+  prePatch = ''
+    substituteInPlace tools/building/createAssemblyInfo.sh \
+      --replace CURRENT_INFORMATIONAL_VERSION="`git rev-parse --short=8 HEAD`" \
+      CURRENT_INFORMATIONAL_VERSION="${builtins.substring 0 8 src.rev}"
+  '';
+
+  passthru = old.passthru // {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+      ];
+    };
+  };
+})
