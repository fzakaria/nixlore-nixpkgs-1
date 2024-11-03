From: "G6KG" <g66ktvhome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Move sublist3r to pkgs/by-name structure
Date: Sun, 03 Nov 2024 13:42:27 +0000
Message-ID: <353380.patch.9bc0229e0e4e@nixpkgs.nixlore.dev>
In-Reply-To: <353380@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380/commits/9bc0229e0e4e0c0f048bbac93b6858b2d6bd3541
X-GitHub-Login: PNP-MA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sublist3r/package.nix | 41 +++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/su/sublist3r/package.nix

diff --git a/pkgs/by-name/su/sublist3r/package.nix b/pkgs/by-name/su/sublist3r/package.nix
new file mode 100644
index 000000000000..6ca7ae0f25a1
--- /dev/null
+++ b/pkgs/by-name/su/sublist3r/package.nix
@@ -0,0 +1,41 @@
+{ lib, python3Packages, fetchFromGitHub }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "sublist3r";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "aboul3la";
+    repo = "Sublist3r";
+    rev = "refs/heads/master"; # Alternatively, use a specific commit or tag
+    sha256 = "0iz94bqsx6v4jj68h4673hq5z1ymlbcjrm8ybnb0w7q863gdpfcy";
+  };
+
+  # List dependencies needed by the package
+  propagatedBuildInputs = with python3Packages; [ requests dnspython ];
+
+  # Outputs, if there are specific directories/files to expose
+  outputs = [ "out" ];
+
+  # Specify any additional post-install steps, if needed
+  postInstall = ''
+    # If Sublist3r includes any additional files to install, you can handle them here.
+  '';
+
+  # Disable tests if necessary; otherwise, configure `checkPhase` for running tests.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Fast subdomains enumeration tool for penetration testers";
+    longDescription = ''
+      Sublist3r is a tool designed to enumerate subdomains for websites using OSINT.
+      It helps penetration testers and bug hunters collect subdomains across various
+      data sources and provides a quick overview of the target's surface area.
+    '';
+    homepage = "https://github.com/aboul3la/Sublist3r";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers;
+      [ PNP-MA ]; # Replace with your Nixpkgs username
+    platforms = platforms.all;
+  };
+}
