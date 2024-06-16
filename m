From: "Dan Nixon" <dan@dan-nixon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poutine: init at 0.11.0
Date: Sun, 16 Jun 2024 12:30:25 +0000
Message-ID: <320243.patch.1a27da95ae76@nixpkgs.nixlore.dev>
In-Reply-To: <320243@nixpkgs.nixlore.dev>
References: <320243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320243/commits/1a27da95ae7641daba42d0c0cbe58130c09d4f45
X-GitHub-Login: DanNixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poutine/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/po/poutine/package.nix

diff --git a/pkgs/by-name/po/poutine/package.nix b/pkgs/by-name/po/poutine/package.nix
new file mode 100644
index 000000000000..75e4c5c9fb47
--- /dev/null
+++ b/pkgs/by-name/po/poutine/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+}:
+buildGoModule rec {
+  pname = "poutine";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "boostsecurityio";
+    repo = "poutine";
+    rev = "v${version}";
+    hash = "sha256-T81Qi79VaZzfKL4niTZQW+gwwiBcyInALrvyUg1V4Ck=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  vendorHash = "sha256-/chq40j+puAI3KdI15vbZwrnzCKrU7g+Z/t9aOXQ1Sg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd ${meta.mainProgram} \
+      --bash <($out/bin/${meta.mainProgram} completions bash) \
+      --fish <($out/bin/${meta.mainProgram} completions fish) \
+      --zsh <($out/bin/${meta.mainProgram} completions zsh)
+  '';
+
+  meta = {
+    description = "A security scanner that detects misconfigurations and vulnerabilities in the build pipelines of a repository.";
+    homepage = "https://github.com/boostsecurityio/poutine";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dannixon ];
+    mainProgram = "poutine";
+  };
+}
