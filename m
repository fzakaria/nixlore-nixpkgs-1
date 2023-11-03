From: "Malte Poll" <1780588+malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] athens: init at 0.12.1
Date: Fri, 03 Nov 2023 23:15:10 +0000
Message-ID: <265349.patch.58cf8505ce73@nixpkgs.nixlore.dev>
In-Reply-To: <265349@nixpkgs.nixlore.dev>
References: <265349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265349/commits/58cf8505ce73d10175d4bbe03818eaf318bb7718
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/at/athens/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/at/athens/package.nix

diff --git a/pkgs/by-name/at/athens/package.nix b/pkgs/by-name/at/athens/package.nix
new file mode 100644
index 000000000000..0dfee342a3c2
--- /dev/null
+++ b/pkgs/by-name/at/athens/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, fetchFromGitHub
+, buildGo121Module
+}:
+buildGo121Module rec {
+  pname = "athens";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "gomods";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-m75Ut1UVwz7uWneBwPxUL7aPOXIpy6YPqIXMwczHOpY=";
+  };
+
+  vendorHash = "sha256-zK4EE242Gbgew33oxAUNxylKdhRdPhqP0Hrpu4sYiFg=";
+
+  CGO_ENABLED = "0";
+  ldflags = [ "-s" "-w" "-buildid=" "-X github.com/gomods/athens/pkg/build.version=${version}" ];
+  flags = [ "-trimpath" ];
+
+  subPackages = [ "cmd/proxy" ];
+
+  postInstall = ''
+    mv $out/bin/proxy $out/bin/athens
+  '';
+
+  meta = with lib; {
+    description = "A Go module datastore and proxy";
+    homepage = "https://github.com/gomods/athens";
+    changelog = "https://github.com/gomods/athens/releases/tag/v${version}";
+    license = licenses.mit;
+    mainProgram = "athens";
+    maintainers = with maintainers; [ katexochen malt3 ];
+    platforms = platforms.unix;
+  };
+}
