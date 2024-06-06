From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] piped: init at 0-unstable-2024-07-12
Date: Thu, 06 Jun 2024 20:05:34 +0000
Message-ID: <317817.patch.779cea638e5b@nixpkgs.nixlore.dev>
In-Reply-To: <317817@nixpkgs.nixlore.dev>
References: <317817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317817/commits/779cea638e5be4317ebea48bb2ce7d0f10aee501
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piped/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/pi/piped/package.nix

diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
new file mode 100644
index 000000000000..e9998198249a
--- /dev/null
+++ b/pkgs/by-name/pi/piped/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  pnpm,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "piped";
+  version = "0-unstable-2024-07-12";
+
+  src = fetchFromGitHub {
+    owner = "TeamPiped";
+    repo = "Piped";
+    rev = "f9ef6a34bbd3f8b6e0888a5bf3597accdcd5e6c9";
+    hash = "sha256-Zfnd62/vG8LUy/6NSrn/U8ScSTnQ6lZboPckdnJjL70=";
+  };
+
+  nativeBuildInputs = [nodejs pnpm.configHook];
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-o6xNq0WFQlwwlFcYlHWWQ8STYTDU+9OTQwBBtMrJu0o=";
+  };
+
+  buildPhase = ''
+    pnpm build
+  '';
+
+  installPhase = ''
+    cp -r dist/ $out
+  '';
+
+  meta = {
+    description = "An alternative privacy-friendly YouTube frontend which is efficient by design";
+    homepage = "https://github.com/TeamPiped/Piped";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [defelo];
+  };
+})
