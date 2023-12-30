From: "Little Starfire" <ltstf1re@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neonmodem: init at 1.0.4
Date: Sat, 30 Dec 2023 06:08:03 +0000
Message-ID: <277660.patch.7712838f289f@nixpkgs.nixlore.dev>
In-Reply-To: <277660@nixpkgs.nixlore.dev>
References: <277660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277660/commits/7712838f289f3c823eade15e30e263f00016e52f
X-GitHub-Login: lsf1re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neonmodem/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ne/neonmodem/package.nix

diff --git a/pkgs/by-name/ne/neonmodem/package.nix b/pkgs/by-name/ne/neonmodem/package.nix
new file mode 100644
index 000000000000..364a84580fcd
--- /dev/null
+++ b/pkgs/by-name/ne/neonmodem/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+}:
+
+buildGoModule rec {
+  pname = "neonmodem";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "mrusme";
+    repo = "neonmodem";
+    rev = "v${version}";
+    hash = "sha256-gc3uPck+2ecqpRtnkvjlTX6H4Dsvn4iynhZEJsNO1bo=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  vendorHash = "sha256-EGltrOKPHpgRNYspIv7LuGJ6SvCtp7TGap/DBa8yHZg=";
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X github.com/mrusme/neonmodem/config.VERSION=v${version}"
+  ];
+
+  postInstall = ''
+    export HOME=$(mktemp -d)
+    mkdir -p $HOME/.cache
+    touch $HOME/.cache/neonmodem.log # must create this file or neonmodem will not generate completitions
+    installShellCompletion --cmd neonmodem \
+      --bash <($out/bin/neonmodem completion bash) \
+      --fish <($out/bin/neonmodem completion fish) \
+      --zsh <($out/bin/neonmodem completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Neon Modem Overdrive";
+    homepage = "https://neonmodem.com/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ltstf1re ];
+  };
+}
