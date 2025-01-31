From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libmaddy-markdown: init at 1.3.0
Date: Fri, 31 Jan 2025 20:44:01 +0000
Message-ID: <378350.patch.eb1be194c333@nixpkgs.nixlore.dev>
In-Reply-To: <378350@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350/commits/eb1be194c33310eabc1c04a397b4d5cc3b98434b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmaddy-markdown/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/libmaddy-markdown/package.nix

diff --git a/pkgs/by-name/li/libmaddy-markdown/package.nix b/pkgs/by-name/li/libmaddy-markdown/package.nix
new file mode 100644
index 000000000000..98a9ee3cff59
--- /dev/null
+++ b/pkgs/by-name/li/libmaddy-markdown/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "libmaddy-markdown";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "progsource";
+    repo = "maddy";
+    tag = finalAttrs.version;
+    hash = "sha256-sVUXACT94PSPcohnOyIp7KK8baCBuf6ZNMIyk6Cfdjg=";
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/include/maddy
+    install -Dm444 include/maddy/* -t $out/include/maddy
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C++ Markdown to HTML header-only parser library";
+    homepage = "https://github.com/progsource/maddy";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.normalcea ];
+    platforms = lib.platforms.unix;
+  };
+})
