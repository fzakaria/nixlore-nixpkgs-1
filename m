From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] home-assistant-custom-components.auth_oidc: init at 0.5.1-alpha
Date: Sat, 18 Jan 2025 19:16:10 +0000
Message-ID: <374868.patch.a0fb46d65f20@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/a0fb46d65f20757c2393952340f9c58891c1d43c
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/auth_oidc/package.nix   | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
new file mode 100644
index 000000000000..b95ac46d9fca
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/auth_oidc/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  aiofiles,
+  bcrypt,
+  jinja2,
+  python-jose,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "christaangoossens";
+  domain = "auth_oidc";
+  version = "0.5.1-alpha";
+
+  src = fetchFromGitHub {
+    owner = "christiaangoossens";
+    repo = "hass-oidc-auth";
+    tag = "v${version}";
+    hash = "sha256-GT82LWzfZzmCACS51mJctT/NeCTckJsJGl3x+wCQGjs=";
+  };
+
+  dependencies = [
+    aiofiles
+    bcrypt
+    jinja2
+    python-jose
+  ];
+
+  meta = {
+    changelog = "https://github.com/christiaangoossens/hass-oidc-auth/releases/tag/v${version}";
+    description = "OpenID Connect authentication provider for Home Assistant";
+    homepage = "https://github.com/christiaangoossens/hass-oidc-auth";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
