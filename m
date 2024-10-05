From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nak: init at 0.7.6
Date: Sat, 05 Oct 2024 15:23:21 +0000
Message-ID: <346688.patch.827c26ef73e8@nixpkgs.nixlore.dev>
In-Reply-To: <346688@nixpkgs.nixlore.dev>
References: <346688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346688/commits/827c26ef73e886f926f6b8d98d58c7f0bb3958f1
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nak/package.nix | 36 +++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/na/nak/package.nix

diff --git a/pkgs/by-name/na/nak/package.nix b/pkgs/by-name/na/nak/package.nix
new file mode 100644
index 000000000000..829f7f403b9b
--- /dev/null
+++ b/pkgs/by-name/na/nak/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGo123Module,
+  fetchFromGitHub,
+}:
+buildGo123Module rec {
+  pname = "nak";
+  version = "0.7.6";
+
+  src = fetchFromGitHub {
+    owner = "fiatjaf";
+    repo = "nak";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-VUSBCvDW53Z+mdAx0bUQIgcsiEwxOnm/FnnMcSC0iks=";
+  };
+
+  vendorHash = "sha256-alex1YEkviR5O0KLGZlOsf1i7s6m1C4LxHdJCogDCng=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  # Integration tests fail (requires connection to relays)
+  doCheck = false;
+
+  meta = {
+    description = "Command-line tool for Nostr things";
+    homepage = "https://github.com/fiatjaf/nak";
+    changelog = "https://github.com/fiatjaf/nak/releases/tag/${version}";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ nartsiss ];
+    mainProgram = "nak";
+  };
+}
