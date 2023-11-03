From: "Adithya Nair" <adtya@adtya.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zs: init at 0.4.1
Date: Fri, 03 Nov 2023 15:17:18 +0000
Message-ID: <265245.patch.f32f9e80464b@nixpkgs.nixlore.dev>
In-Reply-To: <265245@nixpkgs.nixlore.dev>
References: <265245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265245/commits/f32f9e80464b1f641822b3ac763b2dfd34a7b608
X-GitHub-Login: adtya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zs/package.nix | 41 ++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/zs/zs/package.nix

diff --git a/pkgs/by-name/zs/zs/package.nix b/pkgs/by-name/zs/zs/package.nix
new file mode 100644
index 000000000000..cb487888b524
--- /dev/null
+++ b/pkgs/by-name/zs/zs/package.nix
@@ -0,0 +1,41 @@
+{ lib, fetchFromGitea, buildGoModule, installShellFiles }:
+
+buildGoModule rec {
+  pname = "zs";
+  version = "0.4.1";
+
+  src = fetchFromGitea {
+    domain = "git.mills.io";
+    owner = "prologic";
+    repo = "zs";
+    rev = version;
+    hash = "sha256-V8+p19kvVh64yCreNVp4RVdkJkjrq8Q5VbjaJWekZHY=";
+  };
+
+  vendorHash = "sha256-KXcYTYO4wnWOup5uJ6T+XwthX5l2FL02JyOt1Nv51Sg=";
+
+  ldflags = [
+    "-w"
+    "-X=main.Version=${version}"
+    "-X=main.Commit=${src.rev}"
+    "-X=main.Build=1970-01-01T00:00:00+00:00"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd zs \
+      --bash <($out/bin/zs completion bash) \
+      --fish <($out/bin/zs completion fish) \
+      --zsh <($out/bin/zs completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "An extremely minimal static site generator written in Go";
+    homepage = "https://git.mills.io/prologic/zs";
+    changelog = "https://git.mills.io/prologic/zs/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ adtya ];
+    mainProgram = "zs";
+  };
+}
