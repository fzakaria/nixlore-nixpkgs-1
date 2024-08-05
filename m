From: "Builditluc" <git@builditluc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codecrafters-cli: init at 34
Date: Mon, 05 Aug 2024 15:23:55 +0000
Message-ID: <332505.patch.57acdbdb666c@nixpkgs.nixlore.dev>
In-Reply-To: <332505@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505/commits/57acdbdb666ce441776fe47faa924c6050d3b5f4
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codecrafters-cli/package.nix | 52 ++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/co/codecrafters-cli/package.nix

diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
new file mode 100644
index 000000000000..ecbcf5440882
--- /dev/null
+++ b/pkgs/by-name/co/codecrafters-cli/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+}:
+
+buildGoModule rec {
+  pname = "codecrafters-cli";
+  version = "34";
+
+  src = fetchFromGitHub {
+    owner = "codecrafters-io";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-+daBduhjUt7lrjTdXgm1qpZN1oEHC3Nx+ZiOLoO5+s4=";
+    # A shortened git commit hash is part of the version output, and is
+    # needed at build time. Use the `.git` directory to retrieve the
+    # commit SHA, and remove the directory afterwards since it is not needed
+    # after that.
+    leaveDotGit = true;
+    postFetch = ''
+      git -C $"$out" rev-parse --short=7 HEAD > $out/COMMIT
+      rm -rf $out/.git
+    '';
+  };
+
+  vendorHash = "sha256-TQcxzfiqKeCQZUKLHnPjBa/0WsYJhER3fmr4cRGFknw=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/codecrafters-io/cli/internal/utils.Version=${version}"
+  ];
+
+  # ldflags based on metadata from git
+  preBuild = ''
+    ldflags+=" -X github.com/codecrafters-io/cli/internal/utils.Commit=$(cat COMMIT)"
+  '';
+
+  doCheck = true;
+
+  nativeBuildInputs = [ git ];
+
+  meta = with lib; {
+    description = "CodeCrafters CLI to run tests";
+    mainProgram = "codecrafters";
+    homepage = "https://github.com/codecrafters-io/cli";
+    maintainers = with maintainers; [ builditluc ];
+    license = licenses.mit;
+  };
+}
