From: "highjeans" <vivan.waghela23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] inngest: init at 1.11.13
Date: Fri, 06 Jun 2025 13:39:48 +0000
Message-ID: <414522.patch.39b837e08596@nixpkgs.nixlore.dev>
In-Reply-To: <414522@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522/commits/39b837e0859683207e22ca3b098f22f0341b1fb7
X-GitHub-Login: highjeans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inngest/package.nix | 114 ++++++++++++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/in/inngest/package.nix

diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
new file mode 100644
index 000000000000..6b01bc15e3e1
--- /dev/null
+++ b/pkgs/by-name/in/inngest/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+  pnpm_8,
+  nodejs_20,
+  writeScript,
+}:
+let
+  version = "1.11.13";
+  shortCommit = "8b13951";
+
+  src = fetchFromGitHub {
+    owner = "inngest";
+    repo = "inngest";
+    tag = "v${version}";
+    hash = "sha256-+pbt2Lxo1ICikvwZyxxClGaNs/wGHr7wiebYRVwl9+g=";
+  };
+
+  inngest-ui = stdenv.mkDerivation (finalAttrs: {
+    inherit version src;
+    pname = "inngest-ui";
+
+    nativeBuildInputs = [
+      pnpm_8
+      pnpm_8.configHook
+      nodejs_20
+    ];
+
+    buildPhase = ''
+      cd ui/apps/dev-server-ui && pnpm build
+    '';
+
+    installPhase = ''
+      mkdir -p $out
+      cp -r dist $out
+      cp -r .next/routes-manifest.json $out/dist
+    '';
+
+    pnpmWorkspaces = [ "dev-server-ui" ];
+
+    pnpmDeps = pnpm_8.fetchDeps {
+      inherit (finalAttrs) pname pnpmWorkspaces;
+      inherit version src;
+      hash = "sha256-WT6dFxbtyxoNWAVHvBsUtjczkSI88PN/wwKphH49MwM=";
+      sourceRoot = "${finalAttrs.src.name}/ui";
+      fetcherVersion = 1;
+    };
+    pnpmRoot = "ui";
+  });
+in
+buildGoModule {
+  inherit version src inngest-ui;
+  pname = "inngest";
+
+  vendorHash = null;
+
+  preBuild = ''
+    go generate ./...
+    cp -r ${inngest-ui}/dist/* ./pkg/devserver/static
+  '';
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/inngest
+  '';
+
+  ldflags = [
+    "-s -w"
+    "-X github.com/inngest/inngest/pkg/inngest/version.Version=${version}"
+    "-X github.com/inngest/inngest/pkg/inngest/version.Hash=${shortCommit}"
+  ];
+
+  # The Inngest CI/CD uses GoReleaser to build the package, and the env `CGO_ENABLED` is set in the configuration file for GoReleaser
+  # https://github.com/inngest/inngest/blob/main/.goreleaser.yml#L9
+  env.CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/" ];
+
+  passthru.updateScript = writeScript "update-inngest" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -I. -i nu -p nushell common-updater-scripts nix-update
+
+    # Use nix-update to update hashes of src and pnpmDeps
+    nix-update --subpackage inngest-ui
+
+    const pkg = 'pkgs/by-name/in/inngest/package.nix'
+
+    let tags = http get https://api.github.com/repos/inngest/inngest/tags
+    let newest = $tags
+      | sort-by name --natural --reverse
+      | first
+      | str substring 0..6 commit.sha     # Shorten commit SHA
+
+    let newSha = $newest.commit.sha
+
+    # Update shortCommit (used in inngest --version)
+    open $pkg
+      | str replace --regex 'shortCommit = ".*"' $'shortCommit = "($newSha)"'
+      | save $pkg -f
+  '';
+
+  meta = {
+    description = "Queuing and orchestration for modern software teams";
+    homepage = "https://www.inngest.com/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      vivan
+      jpwilliams
+    ];
+    mainProgram = "inngest";
+    platforms = lib.platforms.all;
+  };
+}
