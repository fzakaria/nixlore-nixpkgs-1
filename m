From: "cardboardcpu" <lcarratal7@alumno.uned.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt-tui: init at 0.5.0
Date: Sat, 31 May 2025 22:04:55 +0000
Message-ID: <412774.patch.41330bbd9ae3@nixpkgs.nixlore.dev>
In-Reply-To: <412774@nixpkgs.nixlore.dev>
References: <412774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412774/commits/41330bbd9ae34b60e43e53fb4d5f5a45f34dab7f
X-GitHub-Login: cardboardcpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cardboardcpu <lcarratal7@alumno.uned.es>
---
 maintainers/maintainer-list.nix        |  7 +++++++
 pkgs/by-name/ba/basalt-tui/package.nix | 27 ++++++++++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ba/basalt-tui/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1fe6c64c6000..6263775297fe 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4091,6 +4091,13 @@
     github = "CaptainJawZ";
     githubId = 43111068;
   };
+  # TODO: Figure out handles?
+  cardboardcpu = {
+    name = "Lucas Carratalá";
+    email = "lcarratal7@alumno.uned.es";
+    github = "cardboardcpu";
+    githubId = 185692243;
+  };
   CardboardTurkey = {
     name = "Kiran Ostrolenk";
     email = "kiran@ostrolenk.co.uk";
diff --git a/pkgs/by-name/ba/basalt-tui/package.nix b/pkgs/by-name/ba/basalt-tui/package.nix
new file mode 100644
index 000000000000..754afd26f511
--- /dev/null
+++ b/pkgs/by-name/ba/basalt-tui/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "basalt-tui";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "erikjuhani";
+    repo = "basalt";
+    tag = "basalt/v${finalAttrs.version}";
+    hash = "sha256-JXQRtjxSj/aawYnfbTGp55K3ydvFXqh/6ot+B/aL/ak=";
+  };
+
+  cargoHash = "sha256-Xlk+GEqW2fACBlBBLnDcG4uzzZ+wLQ9rryw4vACZWGM=";
+
+  meta = {
+    description = "TUI Application to manage Obsidian notes directly from the terminal";
+    homepage = "https://github.com/erikjuhani/basalt";
+    license = lib.licenses.mit;
+    mainProgram = "basalt";
+    maintainers = [ lib.maintainers.cardboardcpu ];
+  };
+})
