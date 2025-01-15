From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.auth_oidc: init at 0.5.1-alpha
Date: Wed, 15 Jan 2025 22:58:02 +0000
Message-ID: <374162.patch.30b400cd9321@nixpkgs.nixlore.dev>
In-Reply-To: <374162@nixpkgs.nixlore.dev>
References: <374162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374162/commits/30b400cd9321f342af2fd17db60c10a9e14173e3
X-GitHub-Login: mweinelt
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
