From: "Vladimir Samoylov" <pingme@cageyv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lprobe: init at 0.1.3
Date: Sun, 25 Aug 2024 06:26:16 +0000
Message-ID: <337174.patch.3f5602bf9752@nixpkgs.nixlore.dev>
In-Reply-To: <337174@nixpkgs.nixlore.dev>
References: <337174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337174/commits/3f5602bf9752f024ba541cdc73894dca76d1b003
X-GitHub-Login: cageyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fivexl/lprobe/releases/tag/v0.1.3
---
 pkgs/by-name/lp/lprobe/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/lp/lprobe/package.nix

diff --git a/pkgs/by-name/lp/lprobe/package.nix b/pkgs/by-name/lp/lprobe/package.nix
new file mode 100644
index 000000000000..e0f24d96a718
--- /dev/null
+++ b/pkgs/by-name/lp/lprobe/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libpcap,
+}:
+
+buildGoModule rec {
+  pname = "lprobe";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "fivexl";
+    repo = "lprobe";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-q7lH0aLgQNM4jrrrq2ua+pt4/VknxlzKzDH5J4MwjfA=";
+  };
+
+  vendorHash = "sha256-B3lcE33Ny+XE7nK/QlVcV8yYgzYWNBfoecuL+AcavSk=";
+
+  buildInputs = [
+    libpcap
+  ];
+
+  meta = {
+    description = "A command-line tool to perform Local Health Check Probes inside Container Images (ECS, Docker)";
+    homepage = "https://github.com/fivexl/lprobe";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ cageyv ];
+    mainProgram = "lprobe";
+  };
+}
