From: "nyawox" <nyawox.git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.tapo: init at 2.11.0
Date: Mon, 20 Nov 2023 14:37:55 +0000
Message-ID: <268729.patch.5908fd833735@nixpkgs.nixlore.dev>
In-Reply-To: <268729@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729/commits/5908fd833735822b077099f26ba18e9eb346cbdd
X-GitHub-Login: nyawox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/default.nix             |  1 +
 .../custom-components/tapo/default.nix        | 28 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/tapo/default.nix

diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
index 4a96b305964a..70c448cfb41d 100644
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/default.nix
@@ -3,4 +3,5 @@
 
 {
   prometheus-sensor = callPackage ./prometheus-sensor {};
+  tapo = callPackage ./tapo {};
 }
diff --git a/pkgs/servers/home-assistant/custom-components/tapo/default.nix b/pkgs/servers/home-assistant/custom-components/tapo/default.nix
new file mode 100644
index 000000000000..316bb3ad89a7
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/tapo/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  plugp100,
+}:
+buildHomeAssistantComponent rec {
+  pname = "tapo";
+  version = "2.11.0";
+  src = fetchFromGitHub {
+    owner = "petretiandrea";
+    repo = "home-assistant-tapo-p100";
+    rev = "v${version}";
+    hash = "sha256-44tg0A8nDE2m0EflDnXobzN2CJXNKGoe+aTnbqFxD0s=";
+  };
+
+  propagatedBuildInputs = [
+    plugp100
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/petretiandrea/home-assistant-tapo-p100/blob/v${version}/CHANGELOG.md";
+    description = "A custom integration to control Tapo devices";
+    homepage = "https://github.com/petretiandrea/home-assistant-tapo-p100";
+    maintainers = with maintainers; [nyawox];
+    license = licenses.mit;
+  };
+}
