From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnote: init at 0.15.1
Date: Fri, 20 Dec 2024 12:52:02 +0000
Message-ID: <366799.patch.73982e94c6ae@nixpkgs.nixlore.dev>
In-Reply-To: <366799@nixpkgs.nixlore.dev>
References: <366799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366799/commits/73982e94c6ae964901a0b1171ecdf63be7686552
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnote/package.nix | 134 ++++++++++++++++++++++++++++++
 1 file changed, 134 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnote/package.nix

diff --git a/pkgs/by-name/dn/dnote/package.nix b/pkgs/by-name/dn/dnote/package.nix
new file mode 100644
index 000000000000..0873d9943613
--- /dev/null
+++ b/pkgs/by-name/dn/dnote/package.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
+  nix-update-script,
+  versionCheckHook,
+  postgresqlTestHook,
+  postgresql,
+  defaultApiEndPoint ? "https://api.getdnote.com",
+}:
+
+buildGoModule rec {
+  pname = "dnote";
+  version = "0.15.1";
+
+  src = fetchFromGitHub {
+    owner = "dnote";
+    repo = "dnote";
+    tag = "cli-v${version}";
+    hash = "sha256-2vVopuFf9bx8U3+U4wznC/9nlLtan+fU5v9HUCEI1R4=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit version src;
+    pname = "${pname}-webui";
+    sourceRoot = "${src.name}/pkg/server/assets";
+    hash = "sha256-gUr8ptPsE7uw/F52CZi1P2L7eLgGiELEz6tI+fwAN0I=";
+  };
+
+  overrideModAttrs = oldAttrs: {
+    # Do not add `npmConfigHook` to `goModules`
+    nativeBuildInputs = lib.remove npmHooks.npmConfigHook oldAttrs.nativeBuildInputs;
+    preBuild = null;
+  };
+
+  npmRoot = "pkg/server/assets";
+
+  env = {
+    DBHost = "localhost";
+    DBPort = "5432";
+    DBName = "test_db";
+    DBUser = "postgres";
+    DBPassword = "";
+    DBSkipSSL = true;
+    SmtpUsername = "mock-SmtpUsername";
+    SmtpPassword = "mock-SmtpPassword";
+    SmtpHost = "mock-SmtpHost";
+    SmtpPort = 465;
+    WebURL = "http://localhost:3000";
+    DisableRegistration = false;
+    postgresqlEnableTCP = true;
+  };
+
+  nativeBuildInputs = [
+    npmHooks.npmConfigHook
+    nodejs
+  ];
+
+  nativeCheckInputs = [
+    postgresqlTestHook
+    postgresql
+  ];
+
+  tags = [
+    "fts5"
+  ];
+
+  preBuild = ''
+    patchShebangs .
+
+    pushd pkg/server/assets
+
+    ./styles/build.sh
+    ./js/build.sh
+
+    popd
+  '';
+
+  ldflags = [
+    "-X github.com/dnote/dnote/pkg/server/buildinfo.Version=${version}"
+    "-X github.com/dnote/dnote/pkg/cli/buildinfo.Version=${version}"
+    "-X main.apiEndpoint=${defaultApiEndPoint}"
+    "-X main.versionTag=${version}"
+    "-X github.com/dnote/dnote/pkg/server/buildinfo.Standalone=true"
+    "-X github.com/dnote/dnote/pkg/server/buildinfo.JSFiles=main.js"
+    "-X github.com/dnote/dnote/pkg/server/buildinfo.CSSFiles=main.css"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/dnote-cli
+    mv $out/bin/migrate $out/bin/dnote-migrate
+    mv $out/bin/server $out/bin/dnote-server
+    mv $out/bin/templates $out/bin/dnote-templates
+    mv $out/bin/watcher $out/bin/dnote-watcher
+  '';
+
+  checkFlags = [
+    "-p 1"
+  ];
+
+  vendorHash = "sha256-4mP5z3ZVlHYhItRjkbXvcOxVm6PuZ6viL2GHqzCH9tA=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/dnote-cli";
+  versionCheckProgramArg = [ "version" ];
+  # Fails on darwin:
+  # panic: initializing context: initializing files: creating the dnote dir:
+  #   initializing config dir: creating a directory at /var/empty/.config/dnote: mkdir /var/empty: file exists
+  doInstallCheck = !stdenv.hostPlatform.isDarwin;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Simple command line notebook for programmers";
+    homepage = "https://www.getdnote.com/";
+    changelog = "https://github.com/dnote/dnote/blob/cli-v${version}/CHANGELOG.md";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    license = with lib.licenses; [
+      gpl3Only
+      agpl3Only
+    ];
+  };
+}
