From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atkinson-monolegible:init at 0-unstable-2023-02-27
Date: Mon, 04 Nov 2024 16:17:14 +0000
Message-ID: <353666.patch.46cce423ec19@nixpkgs.nixlore.dev>
In-Reply-To: <353666@nixpkgs.nixlore.dev>
References: <353666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353666/commits/46cce423ec19bb9418a9c2fdcdbec058965cbdb6
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../at/atkinson-monolegible/package.nix       | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/at/atkinson-monolegible/package.nix

diff --git a/pkgs/by-name/at/atkinson-monolegible/package.nix b/pkgs/by-name/at/atkinson-monolegible/package.nix
new file mode 100644
index 000000000000..0673152d2aba
--- /dev/null
+++ b/pkgs/by-name/at/atkinson-monolegible/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "atkinson-monolegible";
+  version = "0-unstable-2023-02-27";
+
+  src = fetchFromGitHub {
+    owner = "Hylian";
+    repo = "atkinson-monolegible";
+    rev = "4d0e404118dece699ca926c310588316bfcd5ac2";
+    hash = "sha256-U09ysphpDjXG/OwPxQDUiLHAYHGfiY+lL4+QIQLPj74=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 AtkinsonMonolegible.ttf -t $out/share/fonts/truetype
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/Hylian/atkinson-monolegible";
+    description = "Mono variant of the Atkinson Hyperlegible typeface";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ Gliczy ];
+  };
+}
