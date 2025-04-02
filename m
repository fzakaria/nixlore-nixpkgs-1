From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cosmic-ext-sway-daemon: init at 0-unstable-2025-04-02
Date: Wed, 02 Apr 2025 22:47:56 +0000
Message-ID: <395615.patch.e4a3eea49e29@nixpkgs.nixlore.dev>
In-Reply-To: <395615@nixpkgs.nixlore.dev>
References: <395615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395615/commits/e4a3eea49e293ace8d82ce01f594011834e1c297
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-ext-sway-daemon/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-sway-daemon/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-sway-daemon/package.nix b/pkgs/by-name/co/cosmic-ext-sway-daemon/package.nix
new file mode 100644
index 000000000000..0c067dd1d5f7
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-sway-daemon/package.nix
@@ -0,0 +1,14 @@
+{ rustPlatform, cosmic-ext-extra-sessions }:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-ext-sway-daemon";
+  inherit (cosmic-ext-extra-sessions.sway) src version;
+
+  sourceRoot = "${finalAttrs.src.name}/sway/cosmic-ext-sway-daemon";
+
+  cargoHash = "sha256-JDZecMs9lfeRT0MA30CaHCJTEwdNM2jNR26VSPPnlQE=";
+
+  meta = cosmic-ext-extra-sessions.sway.meta // {
+    description = "Unofficial Sway alternative session daemon for COSMIC Desktop";
+    mainProgram = "cosmic-ext-sway-daemon";
+  };
+})
