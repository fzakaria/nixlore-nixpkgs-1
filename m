From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastly: move to pkgs/by-name
Date: Sun, 15 Jun 2025 09:24:37 +0000
Message-ID: <416912.patch.5092a04e66aa@nixpkgs.nixlore.dev>
In-Reply-To: <416912@nixpkgs.nixlore.dev>
References: <416912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416912/commits/5092a04e66aad786f37551c1295f7fc5a614a38d
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastly/package.nix | 89 ++++++++++++++++++++++++++++++
 pkgs/misc/fastly/default.nix       | 89 ------------------------------
 pkgs/top-level/all-packages.nix    |  4 --
 3 files changed, 89 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/by-name/fa/fastly/package.nix
 delete mode 100644 pkgs/misc/fastly/default.nix

diff --git a/pkgs/by-name/fa/fastly/package.nix b/pkgs/by-name/fa/fastly/package.nix
new file mode 100644
index 000000000000..184861961908
--- /dev/null
+++ b/pkgs/by-name/fa/fastly/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  fetchurl,
+  fetchFromGitHub,
+  installShellFiles,
+  buildGoModule,
+  go,
+  makeWrapper,
+  viceroy,
+}:
+
+buildGoModule rec {
+  pname = "fastly";
+  version = "11.3.0";
+
+  src = fetchFromGitHub {
+    owner = "fastly";
+    repo = "cli";
+    tag = "v${version}";
+    hash = "sha256-SFBKu30C92BbbwSlmlRU/66mBywROktWUiw8fltFXoA=";
+    # The git commit is part of the `fastly version` original output;
+    # leave that output the same in nixpkgs. Use the `.git` directory
+    # to retrieve the commit SHA, and remove the directory afterwards,
+    # since it is not needed after that.
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse --short HEAD > $out/COMMIT
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  subPackages = [
+    "cmd/fastly"
+  ];
+
+  vendorHash = "sha256-ypimv9xi3mKL6xmmkAYdUO+lspafXpJsP8StaniboE0=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  # Flags as provided by the build automation of the project:
+  #   https://github.com/fastly/cli/blob/7844f9f54d56f8326962112b5534e5c40e91bf09/.goreleaser.yml#L14-L18
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/fastly/cli/pkg/revision.AppVersion=v${version}"
+    "-X github.com/fastly/cli/pkg/revision.Environment=release"
+    "-X github.com/fastly/cli/pkg/revision.GoHostOS=${go.GOHOSTOS}"
+    "-X github.com/fastly/cli/pkg/revision.GoHostArch=${go.GOHOSTARCH}"
+  ];
+  preBuild =
+    let
+      cliConfigToml = fetchurl {
+        url = "https://web.archive.org/web/20240910172801/https://developer.fastly.com/api/internal/cli-config";
+        hash = "sha256-r4ahroyU4hyTN88UK02FvXU8OTQ6OoNInt9WrzZk7Bk=";
+      };
+    in
+    ''
+      cp ${cliConfigToml} ./pkg/config/config.toml
+      ldflags+=" -X github.com/fastly/cli/pkg/revision.GitCommit=$(cat COMMIT)"
+    '';
+
+  preFixup = ''
+    wrapProgram $out/bin/fastly --prefix PATH : ${lib.makeBinPath [ viceroy ]} \
+      --set FASTLY_VICEROY_USE_PATH 1
+  '';
+
+  postInstall = ''
+    export HOME="$(mktemp -d)"
+    installShellCompletion --cmd fastly \
+      --bash <($out/bin/fastly --completion-script-bash) \
+      --zsh <($out/bin/fastly --completion-script-zsh)
+  '';
+
+  meta = with lib; {
+    description = "Command line tool for interacting with the Fastly API";
+    homepage = "https://github.com/fastly/cli";
+    changelog = "https://github.com/fastly/cli/blob/v${version}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      ereslibre
+      shyim
+    ];
+    mainProgram = "fastly";
+  };
+}
diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
deleted file mode 100644
index 184861961908..000000000000
--- a/pkgs/misc/fastly/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  fetchurl,
-  fetchFromGitHub,
-  installShellFiles,
-  buildGoModule,
-  go,
-  makeWrapper,
-  viceroy,
-}:
-
-buildGoModule rec {
-  pname = "fastly";
-  version = "11.3.0";
-
-  src = fetchFromGitHub {
-    owner = "fastly";
-    repo = "cli";
-    tag = "v${version}";
-    hash = "sha256-SFBKu30C92BbbwSlmlRU/66mBywROktWUiw8fltFXoA=";
-    # The git commit is part of the `fastly version` original output;
-    # leave that output the same in nixpkgs. Use the `.git` directory
-    # to retrieve the commit SHA, and remove the directory afterwards,
-    # since it is not needed after that.
-    leaveDotGit = true;
-    postFetch = ''
-      cd "$out"
-      git rev-parse --short HEAD > $out/COMMIT
-      find "$out" -name .git -print0 | xargs -0 rm -rf
-    '';
-  };
-
-  subPackages = [
-    "cmd/fastly"
-  ];
-
-  vendorHash = "sha256-ypimv9xi3mKL6xmmkAYdUO+lspafXpJsP8StaniboE0=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-
-  # Flags as provided by the build automation of the project:
-  #   https://github.com/fastly/cli/blob/7844f9f54d56f8326962112b5534e5c40e91bf09/.goreleaser.yml#L14-L18
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/fastly/cli/pkg/revision.AppVersion=v${version}"
-    "-X github.com/fastly/cli/pkg/revision.Environment=release"
-    "-X github.com/fastly/cli/pkg/revision.GoHostOS=${go.GOHOSTOS}"
-    "-X github.com/fastly/cli/pkg/revision.GoHostArch=${go.GOHOSTARCH}"
-  ];
-  preBuild =
-    let
-      cliConfigToml = fetchurl {
-        url = "https://web.archive.org/web/20240910172801/https://developer.fastly.com/api/internal/cli-config";
-        hash = "sha256-r4ahroyU4hyTN88UK02FvXU8OTQ6OoNInt9WrzZk7Bk=";
-      };
-    in
-    ''
-      cp ${cliConfigToml} ./pkg/config/config.toml
-      ldflags+=" -X github.com/fastly/cli/pkg/revision.GitCommit=$(cat COMMIT)"
-    '';
-
-  preFixup = ''
-    wrapProgram $out/bin/fastly --prefix PATH : ${lib.makeBinPath [ viceroy ]} \
-      --set FASTLY_VICEROY_USE_PATH 1
-  '';
-
-  postInstall = ''
-    export HOME="$(mktemp -d)"
-    installShellCompletion --cmd fastly \
-      --bash <($out/bin/fastly --completion-script-bash) \
-      --zsh <($out/bin/fastly --completion-script-zsh)
-  '';
-
-  meta = with lib; {
-    description = "Command line tool for interacting with the Fastly API";
-    homepage = "https://github.com/fastly/cli";
-    changelog = "https://github.com/fastly/cli/blob/v${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      ereslibre
-      shyim
-    ];
-    mainProgram = "fastly";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e8ab56d029b..ea80b6761dfa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2174,10 +2174,6 @@ with pkgs;
     espanso = espanso-wayland;
   };
 
-  fastly = callPackage ../misc/fastly {
-    # If buildGoModule is overridden, provide a matching version of the go attribute
-  };
-
   f3d_egl = f3d.override { vtk_9 = vtk_9_egl; };
 
   fast-cli = nodePackages.fast-cli;
