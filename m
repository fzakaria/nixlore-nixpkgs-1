From: "renesat" <self@renesat.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _1fps: init at 0.1.10
Date: Thu, 08 Aug 2024 19:26:28 +0000
Message-ID: <333281.patch.cce070e794bf@nixpkgs.nixlore.dev>
In-Reply-To: <333281@nixpkgs.nixlore.dev>
References: <333281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333281/commits/cce070e794bfe637eb6409fc54ef37f0202e4425
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1fps/package.nix | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/_1/_1fps/package.nix

diff --git a/pkgs/by-name/_1/_1fps/package.nix b/pkgs/by-name/_1/_1fps/package.nix
new file mode 100644
index 000000000000..a8ec077491ce
--- /dev/null
+++ b/pkgs/by-name/_1/_1fps/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  xorg,
+}:
+buildGoModule rec {
+  pname = "1fps";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "1fpsvideo";
+    repo = "1fps";
+    rev = "v${version}";
+    hash = "sha256-3uPGFxEWmKQxQWPmotZI29GykUGQDjtDjFPps4QMs0M=";
+  };
+
+  proxyVendor = true;
+
+  vendorHash = "sha256-J3RGQhjpGURmXOwq19BbbNg5ERrUXHnSG5Id6gX7Nug=";
+
+  buildInputs = [
+    xorg.libX11
+    xorg.libXtst
+    xorg.libXi
+  ];
+
+  meta = {
+    description = "Encrypted Screen Sharing";
+    homepage = "https://1fps.video";
+    license = lib.licenses.fsl11Asl20;
+    maintainers = with lib.maintainers; [ renesat ];
+    mainProgram = "1fps";
+  };
+}
