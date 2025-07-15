From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldap-manager: init at 1.1.4
Date: Tue, 15 Jul 2025 16:45:06 +0000
Message-ID: <425497.patch.a4c3bce35b7f@nixpkgs.nixlore.dev>
In-Reply-To: <425497@nixpkgs.nixlore.dev>
References: <425497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425497/commits/a4c3bce35b7f235f09a82e95b2f5fbad67e282aa
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldap-manager/package.nix | 120 +++++++++++++++++++++++
 1 file changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/ld/ldap-manager/package.nix

diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
new file mode 100644
index 000000000000..f79f1b6a6afd
--- /dev/null
+++ b/pkgs/by-name/ld/ldap-manager/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchpatch,
+  stdenvNoCC,
+  nodejs,
+  pnpm_10,
+  templ,
+  pnpmConfigHook,
+  fetchPnpmDeps,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  version = "1.1.4";
+
+  src = fetchFromGitHub {
+    owner = "netresearch";
+    repo = "ldap-manager";
+    tag = "v${version}";
+    hash = "sha256-G4UUgjTbRmVmbLvSv95kwhqnTUCygW8plkdYFGcHBqE=";
+  };
+
+  frontend = stdenvNoCC.mkDerivation {
+    pname = "ldap-manager-frontend";
+    inherit version src;
+
+    nativeBuildInputs = [
+      nodejs
+      pnpmConfigHook
+      pnpm_10
+    ];
+
+    pnpmDeps = fetchPnpmDeps {
+      pname = "ldap-manager";
+      inherit version src;
+      pnpm = pnpm_10;
+      fetcherVersion = 3;
+      hash = "sha256-XFdKb43NxslB60GEDIBbKFYRClq0SeUqPwA81SAZaug=";
+    };
+
+    buildPhase = ''
+      runHook preBuild
+
+      pnpm css:build
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r internal/web/static $out/static
+
+      runHook postInstall
+    '';
+  };
+in
+
+buildGoModule (finalAttrs: {
+  pname = "ldap-manager";
+  inherit version src;
+
+  vendorHash = "sha256-ekgnjhO9GAml/A8pf9Hj6lseYJkvvf87f7tiwWixyKU=";
+
+  nativeBuildInputs = [
+    templ
+  ];
+
+  patches = [
+    # Add --version support
+    # https://github.com/netresearch/ldap-manager/pull/462
+    (fetchpatch {
+      url = "https://github.com/netresearch/ldap-manager/pull/462.patch";
+      hash = "sha256-OykLep7uGZ79/lqOC4KNnSThCqQsmDo6vDqaoWVX3XI=";
+    })
+  ];
+
+  excludedPackages = [
+    "internal/e2e"
+    "internal/integration"
+  ];
+
+  preBuild = ''
+    cp -r ${frontend}/static/* internal/web/static/
+    templ generate
+  '';
+
+  ldflags = [
+    "-s"
+    "-X github.com/netresearch/ldap-manager/internal/version.Version=${finalAttrs.version}"
+    "-X github.com/netresearch/ldap-manager/internal/version.BuildTimestamp=1970-01-01T00:00:00"
+  ];
+
+  postInstall = ''
+    mv $out/bin/ldap-manager $out/bin/ldap-passwd
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Web frontend that allows users to administrate their LDAP users";
+    homepage = "https://github.com/netresearch/ldap-manager";
+    changelog = "https://github.com/netresearch/ldap-manager/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux;
+    mainProgram = "ldap-passwd";
+  };
+})
