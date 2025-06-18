From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gramps-web: init at 25.6.0
Date: Wed, 18 Jun 2025 11:18:28 +0000
Message-ID: <417806.patch.13c771921e00@nixpkgs.nixlore.dev>
In-Reply-To: <417806@nixpkgs.nixlore.dev>
References: <417806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417806/commits/13c771921e00ebe3572ec80dd79218197aae1ce3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gramps-web/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/gr/gramps-web/package.nix

diff --git a/pkgs/by-name/gr/gramps-web/package.nix b/pkgs/by-name/gr/gramps-web/package.nix
new file mode 100644
index 000000000000..b298f62a8e5b
--- /dev/null
+++ b/pkgs/by-name/gr/gramps-web/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "gramps-web";
+  version = "25.6.0";
+
+  src = fetchFromGitHub {
+    owner = "gramps-project";
+    repo = "gramps-web";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rcgvog9OPIuP0QyWDh8vqkpF/upUtB7FthCHLzG64C0=";
+  };
+
+  npmDepsHash = "sha256-05s6JbH6hCqLNtOKAx4E56xEuHTGdT/957d6Gg4MiKk=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/gramps-web/
+    cp -r dist $out/share/gramps-web/static
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Frontend for Gramps Web";
+    homepage = "https://github.com/gramps-project/gramps-web";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.platforms.all;
+  };
+})
