From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maddy-markdown: init at 1.3.0
Date: Mon, 09 Dec 2024 05:55:42 +0000
Message-ID: <363469.patch.2acc66e10449@nixpkgs.nixlore.dev>
In-Reply-To: <363469@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469/commits/2acc66e10449384f5f3894ee35e480897143a5c2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maddy-markdown/package.nix | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ma/maddy-markdown/package.nix

diff --git a/pkgs/by-name/ma/maddy-markdown/package.nix b/pkgs/by-name/ma/maddy-markdown/package.nix
new file mode 100644
index 000000000000..b3d8de860b09
--- /dev/null
+++ b/pkgs/by-name/ma/maddy-markdown/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "maddy-markdown";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "progsource";
+    repo = "maddy";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-sVUXACT94PSPcohnOyIp7KK8baCBuf6ZNMIyk6Cfdjg=";
+  };
+
+  postInstall = ''
+    mkdir $out
+    mv include $out/include
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "C++ Markdown to HTML header-only parser library";
+    homepage = "https://github.com/progsource/maddy";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      normalcea
+      getchoo
+    ];
+    platforms = platforms.unix;
+  };
+})
