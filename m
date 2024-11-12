From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.systemair: init at 0.2.0
Date: Tue, 12 Nov 2024 20:32:59 +0000
Message-ID: <355509.patch.a1fc14ab31ac@nixpkgs.nixlore.dev>
In-Reply-To: <355509@nixpkgs.nixlore.dev>
References: <355509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355509/commits/a1fc14ab31ac960493beb534eae21ec068bcaf38
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/systemair/package.nix   | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/systemair/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/systemair/package.nix b/pkgs/servers/home-assistant/custom-components/systemair/package.nix
new file mode 100644
index 000000000000..83cc9199a20d
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/systemair/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "tesharp";
+  domain = "systemair";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "systemair";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-lzFnKPkBOt2fkVGWCj1M/skSr8V39GgDHS+0HD4ACAw=";
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/tesharp/systemair/releases/tag/v${version}";
+    description = "Home Assistant component for Systemair SAVE Connect 2";
+    homepage = "https://github.com/tesharp/systemair";
+    maintainers = with maintainers; [ uvnikita ];
+    license = licenses.mit;
+  };
+}
