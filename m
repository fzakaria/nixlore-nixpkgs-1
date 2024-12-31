From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] os-agent: init at 1.6.0
Date: Tue, 31 Dec 2024 16:27:33 +0000
Message-ID: <369713.patch.2b3db55d5a6e@nixpkgs.nixlore.dev>
In-Reply-To: <369713@nixpkgs.nixlore.dev>
References: <369713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369713/commits/2b3db55d5a6e201d4a71a806fd146105bec6b3d9
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

os-agent: update src and ldFlags

os-agent: add passthru scripts
---
 pkgs/by-name/os/os-agent/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/os/os-agent/package.nix

diff --git a/pkgs/by-name/os/os-agent/package.nix b/pkgs/by-name/os/os-agent/package.nix
new file mode 100644
index 000000000000..921443d97d23
--- /dev/null
+++ b/pkgs/by-name/os/os-agent/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "os-agent";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "home-assistant";
+    repo = "os-agent";
+    tag = "${version}";
+    hash = "sha256-euBoRlgYtQmuYyIxD3yxbvXc4Zcke2JXGOlBmY0mRZU=";
+  };
+
+  vendorHash = "sha256-zWvvQsEBtGX2qa6HoG2sYv8q5fi/wM0eDQa8jLjh4+A=";
+
+  ldFlags = [
+    "-X main.version="
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Daemon allowing to control OS features through D-Bus";
+    homepage = "https://github.com/home-assistant/os-agent";
+    changelog = "https://github.com/home-assistant/os-agent/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "os-agent";
+  };
+}
