From: "Diogo Correia" <dv_correia@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whoami: init at 1.10.3
Date: Mon, 14 Oct 2024 23:52:52 +0000
Message-ID: <348647.patch.964f3946dc93@nixpkgs.nixlore.dev>
In-Reply-To: <348647@nixpkgs.nixlore.dev>
References: <348647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348647/commits/964f3946dc93663084ce301306780190b29c16f7
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whoami/package.nix | 34 ++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/wh/whoami/package.nix

diff --git a/pkgs/by-name/wh/whoami/package.nix b/pkgs/by-name/wh/whoami/package.nix
new file mode 100644
index 000000000000..d47aaed3ed46
--- /dev/null
+++ b/pkgs/by-name/wh/whoami/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "whoami";
+  version = "1.10.3";
+
+  src = fetchFromGitHub {
+    owner = "traefik";
+    repo = "whoami";
+    rev = "v${version}";
+    hash = "sha256-wzxgmysqn4aWAZEaMjMwHdHLe4UZ4nwdNFJw5X7fuKQ=";
+  };
+
+  vendorHash = "sha256-qDfkYIAymkFUtbKka9OLoYjT+S9KhOra2UtOvhoz5Mw=";
+
+  ldflags = [ "-s" ];
+
+  CGO_ENABLED = 0;
+
+  doCheck = false;
+
+  meta = {
+    description = "Tiny Go server that prints os information and HTTP request to output";
+    mainProgram = "whoami";
+    homepage = "https://github.com/traefik/whoami";
+    changelog = "https://github.com/traefik/whoami/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dvcorreia ];
+  };
+}
