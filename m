From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dependabot-cli: init at 1.45.0
Date: Wed, 03 Jan 2024 22:23:51 +0000
Message-ID: <278587.patch.51cf7b9257e3@nixpkgs.nixlore.dev>
In-Reply-To: <278587@nixpkgs.nixlore.dev>
References: <278587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278587/commits/51cf7b9257e3a3156460b8ccf51a4f419a769cb5
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/dependabot-cli/default.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/tools/misc/dependabot-cli/default.nix

diff --git a/pkgs/tools/misc/dependabot-cli/default.nix b/pkgs/tools/misc/dependabot-cli/default.nix
new file mode 100644
index 000000000000..714beb3fc8d1
--- /dev/null
+++ b/pkgs/tools/misc/dependabot-cli/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "dependabot-cli";
+  version = "1.45.0";
+
+  src = fetchFromGitHub {
+    owner = "dependabot";
+    repo = "cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ndddBapkFwGz2TdvbQ1rM7uQze7h+8OAeB7HV3y4WwY=";
+  };
+
+  vendorHash = "sha256-Cw0LHP/7xKx7vktfL3/ytaB2vAYrHs432Llnp6Pn4QE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/dependabot/cli/cmd/dependabot/internal/cmd.version=${version}"
+  ];
+
+  postPatch = ''
+    # Requires Docker daemon
+    substituteInPlace cmd/dependabot/dependabot_test.go \
+      --replace "TestDependabot" "SkipDependabot"
+    substituteInPlace internal/infra/run_test.go \
+      --replace "TestRun" "SkipRun"
+  '';
+
+  meta = with lib; {
+    description = "A tool for testing and debugging Dependabot update jobs";
+    homepage = "https://github.com/dependabot/cli";
+    changelog = "https://github.com/dependabot/cli/releases/tag/v${version}";
+    maintainers = with maintainers; [ jamiemagee ];
+    license = licenses.mit;
+    mainProgram = "dependabot";
+  };
+}
