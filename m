From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/29] corrected package location
Date: Fri, 26 Apr 2024 21:48:55 +0000
Message-ID: <307074.patch.218e466a9dfd@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/218e466a9dfd56e08b176385e9a88dc091af10c2
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temp-throttle/package.nix | 30 +++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/te/temp-throttle/package.nix

diff --git a/pkgs/by-name/te/temp-throttle/package.nix b/pkgs/by-name/te/temp-throttle/package.nix
new file mode 100644
index 000000000000..b0632744a754
--- /dev/null
+++ b/pkgs/by-name/te/temp-throttle/package.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+let
+  version = "3.01";
+in
+stdenv.mkDerivation {
+  inherit version;
+  pname = "temp-throttle";
+  src = fetchFromGitHub {
+    owner = "Sepero";
+    repo = "temp-throttle";
+    rev = "v${version}";
+    sha256 = "sha256-dprVBzjLbytCb6eo656XWjF0klMy3zej7FCI9fUYAmg=";
+  };
+  meta = with lib; {
+    homepage = "https://github.com/Sepero/temp-throttle";
+    description = "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
+    mainProgram = "temp-throttle";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Sepero ];
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin $out/etc
+    cp usr/sbin/temp-throttle $out/bin/
+    cp etc/temp-throttle.conf $out/etc/temp-throttle.conf.example
+  '';
+}
+
