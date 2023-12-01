From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] librenms-agent: init at 1.2.6b5
Date: Fri, 01 Dec 2023 11:35:52 +0000
Message-ID: <271427.patch.a7be599d60f9@nixpkgs.nixlore.dev>
In-Reply-To: <271427@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427/commits/a7be599d60f9e34a7fef42494de1c80c18b19a36
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librenms-agent/package.nix | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/li/librenms-agent/package.nix

diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
new file mode 100644
index 000000000000..7ea0cca64bfa
--- /dev/null
+++ b/pkgs/by-name/li/librenms-agent/package.nix
@@ -0,0 +1,30 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  pname = "librenms-agent";
+  version = "1.2.6b5";
+
+  src = fetchFromGitHub {
+    owner = "librenms";
+    repo = "librenms-agent";
+    # upstream provides no git tags
+    rev = "f6d6ff5b88bd47e738754fe72c4a4e5eb4e78d08";
+    hash = "sha256-b62xkwJ09BQe/XRXZqnOr5JUpLjLIqYRETr/wTim/h4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 0750 check_mk_agent -t $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Agent that provides data to LibreNMS";
+    homepage = "https://github.com/librenms/librenms-agent";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ eliandoran ];
+    platforms = platforms.linux;
+  };
+}
