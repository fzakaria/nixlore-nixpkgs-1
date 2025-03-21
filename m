From: "kpcyrd" <git@rxv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt-swarm: init at 0.5.0
Date: Fri, 21 Mar 2025 14:29:56 +0000
Message-ID: <391877.patch.578393e1d63d@nixpkgs.nixlore.dev>
In-Reply-To: <391877@nixpkgs.nixlore.dev>
References: <391877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391877/commits/578393e1d63d16a11af7a0d7606d57142bdbc38e
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt-swarm/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ap/apt-swarm/package.nix

diff --git a/pkgs/by-name/ap/apt-swarm/package.nix b/pkgs/by-name/ap/apt-swarm/package.nix
new file mode 100644
index 000000000000..a31c0885b14c
--- /dev/null
+++ b/pkgs/by-name/ap/apt-swarm/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "apt-swarm";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "kpcyrd";
+    repo = "apt-swarm";
+    tag = "v${version}";
+    hash = "sha256-XE8VSMNqm131BBRIAycQebdGPiunMCG1fVnEffmej1o=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Iu4CcBgcvRcERZdEZQP6fGGBVvyctpKrzFaoW/eIr5c=";
+
+  meta = {
+    description = "Experimental p2p gossip network for OpenPGP signature transparency";
+    homepage = "https://github.com/kpcyrd/apt-swarm";
+    changelog = "https://github.com/kpcyrd/apt-swarm/releases/tag/v${version}";
+    mainProgram = "apt-swarm";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ kpcyrd ];
+    platforms = lib.platforms.all;
+  };
+}
