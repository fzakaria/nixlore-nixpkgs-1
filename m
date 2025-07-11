From: "terrorbyte" <1601039+terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foks: init at 0.1.7
Date: Fri, 11 Jul 2025 19:45:54 +0000
Message-ID: <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
In-Reply-To: <424406@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406/commits/8e36f892744761a8d6f6eed2d8d400abd1829d82
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foks-server/package.nix | 63 +++++++++++++++++++++++++
 pkgs/by-name/fo/foks/package.nix        | 62 ++++++++++++++++++++++++
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/fo/foks-server/package.nix
 create mode 100644 pkgs/by-name/fo/foks/package.nix

diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix
new file mode 100644
index 000000000000..5cffeb4a7033
--- /dev/null
+++ b/pkgs/by-name/fo/foks-server/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  foks,
+  pcsclite,
+  pkg-config,
+  stdenv,
+  buildPackages,
+}:
+let
+  templFoks = buildPackages.templ.overrideAttrs (old: {
+    pname = "templ-foks";
+    version = "0.3.833";
+    src = old.src.override {
+      hash = "sha256-4K1MpsM3OuamXRYOllDsxxgpMRseFGviC4RJzNA7Cu8=";
+    };
+    vendorHash = "sha256-OPADot7Lkn9IBjFCfbrqs3es3F6QnWNjSOHxONjG4MM=";
+  });
+in
+buildGoModule (finalAttrs: {
+  pname = "foks-server";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "foks-proj";
+    repo = "go-foks";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UZ4BZ2/S44hnG+uLHtWR/qqQtr6tbbQbQOgIrN4ciT0=";
+  };
+
+  vendorHash = "sha256-+ysHa5KNhoxtoXPgOWC9ZDJKYqF+84s7oyxRib2S6a8=";
+
+  postPatch = ''
+    cd ./server/web/templates
+    templ generate
+    cd -
+  '';
+  postInstall = ''
+    ln -s $out/bin/{foks-server,git-remote-foks}
+  '';
+
+  subPackages = [ "server/foks-server" ];
+  excludedPackages = [ "server" ];
+
+  buildInputs = lib.optionals (stdenv.hostPlatform.isLinux) [ pcsclite ];
+  nativeBuildInputs = [
+    pkg-config
+    templFoks
+    foks
+  ];
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Federated key management and distribution system";
+    homepage = "https://foks.pub";
+    downloadPage = "https://github.com/foks-proj/go-foks";
+    changelog = "https://github.com/foks-proj/go-foks/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ poptart ];
+    mainProgram = "foks";
+  };
+})
diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
new file mode 100644
index 000000000000..caf6f5d99cf7
--- /dev/null
+++ b/pkgs/by-name/fo/foks/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pcsclite,
+  pkg-config,
+  stdenv,
+  templ,
+  buildPackages,
+}:
+let
+  templFoks = buildPackages.templ.overrideAttrs (old: {
+    pname = "templ-foks";
+    version = "0.3.833";
+    src = old.src.override {
+      hash = "sha256-4K1MpsM3OuamXRYOllDsxxgpMRseFGviC4RJzNA7Cu8=";
+    };
+    vendorHash = "sha256-OPADot7Lkn9IBjFCfbrqs3es3F6QnWNjSOHxONjG4MM=";
+  });
+in
+buildGoModule (finalAttrs: {
+  pname = "foks";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "foks-proj";
+    repo = "go-foks";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UZ4BZ2/S44hnG+uLHtWR/qqQtr6tbbQbQOgIrN4ciT0=";
+  };
+
+  vendorHash = "sha256-+ysHa5KNhoxtoXPgOWC9ZDJKYqF+84s7oyxRib2S6a8=";
+
+  postPatch = ''
+    cd ./server/web/templates
+    ${templFoks}/bin/templ generate
+    cd -
+  '';
+  postInstall = ''
+    ln -s $out/bin/{foks,git-remote-foks}
+  '';
+
+  subPackages = [ "client/foks" ];
+  excludedPackages = [ "server" ];
+
+  buildInputs = lib.optionals (stdenv.hostPlatform.isLinux) [ pcsclite ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Federated key management and distribution system";
+    homepage = "https://foks.pub";
+    downloadPage = "https://github.com/foks-proj/go-foks";
+    changelog = "https://github.com/foks-proj/go-foks/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ poptart ];
+    mainProgram = "foks";
+  };
+})
