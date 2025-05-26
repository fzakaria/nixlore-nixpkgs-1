From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biz-ud-gothic: init at 1.051
Date: Mon, 26 May 2025 15:29:50 +0000
Message-ID: <411145.patch.a46dd57329b7@nixpkgs.nixlore.dev>
In-Reply-To: <411145@nixpkgs.nixlore.dev>
References: <411145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411145/commits/a46dd57329b76fe3907ba3c5c83abe4d4a5716ef
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biz-ud-gothic/package.nix | 41 +++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/bi/biz-ud-gothic/package.nix

diff --git a/pkgs/by-name/bi/biz-ud-gothic/package.nix b/pkgs/by-name/bi/biz-ud-gothic/package.nix
new file mode 100644
index 000000000000..17db66a647e5
--- /dev/null
+++ b/pkgs/by-name/bi/biz-ud-gothic/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "biz-ud-gothic";
+  version = "1.051";
+
+  src = fetchzip {
+    # Sticking with this assets file due to ongoing discussions.
+    # We may switch to a different asset once the issue is resolved or clarifications are provided.
+    # ref: https://github.com/googlefonts/morisawa-biz-ud-gothic/issues/47
+    url = "https://github.com/googlefonts/morisawa-biz-ud-gothic/releases/download/v${finalAttrs.version}/morisawa-biz-ud-gothic-fonts.zip";
+    hash = "sha256-7PlIrQX1fnFHXm7mjfoOCVp3GSnLT2GlVZdSoZbh/s4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 fonts/ttf/*.ttf -t "$out/share/fonts/truetype/"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Universal Design Japanese font";
+    homepage = "https://github.com/googlefonts/morisawa-biz-ud-gothic";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+    platforms = lib.platforms.all;
+  };
+})
