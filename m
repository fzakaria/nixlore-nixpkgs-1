From: "firesquid6" <jdeiss06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] make the default.nix for dotcopy
Date: Wed, 06 Mar 2024 01:07:36 +0000
Message-ID: <293622.patch.d79bd257ff7d@nixpkgs.nixlore.dev>
In-Reply-To: <293622@nixpkgs.nixlore.dev>
References: <293622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293622/commits/d79bd257ff7d4d12f78973bf1b95e403d547dd38
X-GitHub-Login: FireSquid6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotcopy/default.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/do/dotcopy/default.nix

diff --git a/pkgs/by-name/do/dotcopy/default.nix b/pkgs/by-name/do/dotcopy/default.nix
new file mode 100644
index 000000000000..f27071cbb080
--- /dev/null
+++ b/pkgs/by-name/do/dotcopy/default.nix
@@ -0,0 +1,57 @@
+# I just copied this from Hugo's package becuase I don't know what I'm doing
+{ stdenv
+, lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, buildPackages
+, testers
+, hugo
+}:
+
+buildGoModule rec {
+  pname = "dotcopy";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "firesquid6";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+  };
+
+  tags = [ "extended" ];
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # idk what this does
+  # ldflags = [ "-s" "-w" "-X github.com/gohugoio/hugo/common/hugo.vendorInfo=nixpkgs" ];
+
+  # yeah I should figure out manuals and stuff
+  # postInstall = let emulator = stdenv.hostPlatform.emulator buildPackages; in ''
+  #   ${emulator} $out/bin/hugo gen man
+  #   installManPage man/*
+  #   installShellCompletion --cmd hugo \
+  #     --bash <(${emulator} $out/bin/hugo completion bash) \
+  #     --fish <(${emulator} $out/bin/hugo completion fish) \
+  #     --zsh  <(${emulator} $out/bin/hugo completion zsh)
+  # '';
+
+  # don't thing I need this either
+  # passthru.tests.version = testers.testVersion {
+  #   package = ;
+  #   command = "hugo version";
+  #   version = "v${version}";
+  # };
+
+  meta = with lib; {
+    description = "A linux dotfile manager";
+    homepage = "https://dotcopy.firesquid.co";
+    license = licenses.gpl3;
+    longDescription = ''
+      Dotcopy is a linux dotfile manager that allows you to "compile" your dotfiles to use the same template for multiple machines.
+    '';
+    maintainers = with maintainers; [ firesquid6 ];
+  };
+}
