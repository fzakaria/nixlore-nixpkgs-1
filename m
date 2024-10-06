From: "Erno Hopearuoho" <erno.hopearuoho@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coroot-node-agent: init at 1.22.2
Date: Sun, 06 Oct 2024 10:29:42 +0000
Message-ID: <346845.patch.f543565191f1@nixpkgs.nixlore.dev>
In-Reply-To: <346845@nixpkgs.nixlore.dev>
References: <346845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346845/commits/f543565191f1e794ead1c0a4185febc6c544ea97
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coroot-node-agent/package.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/co/coroot-node-agent/package.nix

diff --git a/pkgs/by-name/co/coroot-node-agent/package.nix b/pkgs/by-name/co/coroot-node-agent/package.nix
new file mode 100644
index 000000000000..2cad39afda69
--- /dev/null
+++ b/pkgs/by-name/co/coroot-node-agent/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  systemdLibs,
+}:
+
+buildGoModule rec {
+  pname = "coroot-node-agent";
+  version = "1.22.2";
+
+  src = fetchFromGitHub {
+    owner = "coroot";
+    repo = "coroot-node-agent";
+    rev = "v${version}";
+    hash = "sha256-b9JI0q6CF4D+sdfuwTkouAwJF/ghJByzsQBehwXttoU=";
+  };
+
+  vendorHash = "sha256-OZj3t8eFDbk2zZ+zGlgV8o9VC4/vYalIEm2dhD2JwK8=";
+
+  buildInputs = [ systemdLibs ];
+
+  CGO_CFLAGS = "-I ${systemdLibs}/include";
+
+  meta = {
+    description = "Prometheus exporter based on eBPF";
+    homepage = "https://github.com/coroot/coroot-node-agent";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ errnoh ];
+    mainProgram = "coroot-node-agent";
+  };
+}
