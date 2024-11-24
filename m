From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fastapi-dls: init at 1.5.2
Date: Sun, 24 Nov 2024 08:36:15 +0000
Message-ID: <358647.patch.080c074f53ce@nixpkgs.nixlore.dev>
In-Reply-To: <358647@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647/commits/080c074f53ce96cfcd7bf00968c20c2ecdaaec57
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastapi-dls/package.nix | 70 +++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastapi-dls/package.nix

diff --git a/pkgs/by-name/fa/fastapi-dls/package.nix b/pkgs/by-name/fa/fastapi-dls/package.nix
new file mode 100644
index 000000000000..16d9d1a24e80
--- /dev/null
+++ b/pkgs/by-name/fa/fastapi-dls/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  python3,
+  fetchFromGitLab,
+  gitUpdater,
+  makeWrapper,
+}:
+
+let
+
+  pythonEnv = python3.withPackages (
+    packages:
+    with packages;
+    [
+      fastapi
+      uvicorn
+      python-jose
+      pycryptodome
+      python-dateutil
+      sqlalchemy
+      markdown
+      python-dotenv
+    ]
+    ++ uvicorn.optional-dependencies.standard
+  );
+
+  version = "1.5.2";
+
+in
+python3.pkgs.buildPythonApplication {
+  pname = "fastapi-dls";
+  inherit version;
+  pyproject = false;
+
+  src = fetchFromGitLab {
+    domain = "git.collinwebdesigns.de";
+    owner = "oscar.krause";
+    repo = "fastapi-dls";
+    rev = "refs/tags/${version}";
+    hash = "sha256-0j4VQT+aVq3vzJM8atuCW9pSAhGqcjjehTM/EAX5egM=";
+  };
+
+  # Don't create .orig files if the patch isn't an exact match.
+  patchFlags = [
+    "--no-backup-if-mismatch"
+    "-p1"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/bin $out/share/fastapi-dls
+    cp -r README.md app $out/share/fastapi-dls
+
+    makeWrapper ${pythonEnv}/bin/uvicorn $out/bin/fastapi-dls \
+      --add-flags "--app-dir $out/share/fastapi-dls/app" \
+      --add-flags "--proxy-headers" \
+      --add-flags "main:app"
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Minimal Delegated License Service (DLS)";
+    homepage = "https://git.collinwebdesigns.de/oscar.krause/fastapi-dls";
+    changelog = "https://git.collinwebdesigns.de/oscar.krause/fastapi-dls/-/releases/${version}";
+    license = lib.licenses.unfree;
+    mainProgram = "fastapi-dls";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ MakiseKurisu ];
+  };
+}
