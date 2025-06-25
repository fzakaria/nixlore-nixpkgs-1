From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlux: init at 0.1.8
Date: Wed, 25 Jun 2025 18:51:58 +0000
Message-ID: <420004.patch.56ff6a8f45d5@nixpkgs.nixlore.dev>
In-Reply-To: <420004@nixpkgs.nixlore.dev>
References: <420004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420004/commits/56ff6a8f45d5ad588432e385e1b02cf79c226cb4
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlux/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprlux/package.nix

diff --git a/pkgs/by-name/hy/hyprlux/package.nix b/pkgs/by-name/hy/hyprlux/package.nix
new file mode 100644
index 000000000000..7c4a48fc180c
--- /dev/null
+++ b/pkgs/by-name/hy/hyprlux/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hyprlux";
+  version = "0.1.8";
+
+  src = fetchFromGitHub {
+    owner = "amadejkastelic";
+    repo = "Hyprlux";
+    tag = finalAttrs.version;
+    hash = "sha256-9BDMqnvm5w1W7Tsuu8ixCpc8oVECe1twXwIw+z5HRdM=";
+  };
+
+  cargoHash = "sha256-A2LMCtgtMYjnUE3vhC4EqJpcuJSz1DBXbt5BCvhlU14=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hyprland utility that automates vibrance and night light control";
+    homepage = "https://github.com/amadejkastelic/Hyprlux";
+    changelog = "https://github.com/amadejkastelic/Hyprlux/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+    mainProgram = "hyprlux";
+  };
+})
