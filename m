From: "vinylen" <victor@viclab.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-rook-ceph: init at 0.9.3
Date: Tue, 15 Apr 2025 08:27:39 +0000
Message-ID: <398797.patch.b7e9eb8362d8@nixpkgs.nixlore.dev>
In-Reply-To: <398797@nixpkgs.nixlore.dev>
References: <398797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398797/commits/b7e9eb8362d8f0748c811983630ee09d3bae19bc
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-rook-ceph/package.nix | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubectl-rook-ceph/package.nix

diff --git a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
new file mode 100644
index 000000000000..61510ef99059
--- /dev/null
+++ b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
@@ -0,0 +1,52 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubectl-rook-ceph";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    owner = "rook";
+    repo = "kubectl-rook-ceph";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-stWuRej3ogGETLzVabMRfakoK358lJbK56/hjBh2k2M=";
+  };
+
+  vendorHash = "sha256-fB3S946nv1uH9blek6w2EmmYYcdnBcEbmYELfPH9A04=";
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/kubectl-rook-ceph
+  '';
+  # FIXME: uncomment once https://github.com/rook/kubectl-rook-ceph/issues/353 has been resolved
+  # nativeBuildInputs = [ installShellFiles ];
+  # postInstall =
+  #   ''
+  #     ln -s $out/bin/cmd $out/bin/kubectl-rook-ceph
+  #   ''
+  #   + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  #     let
+  #       emulator = stdenv.hostPlatform.emulator buildPackages;
+  #     in
+  #     ''
+  #       installShellCompletion --cmd kubectl-rook-ceph \
+  #       --bash <(${emulator} $out/bin/kubectl-rook-ceph completion bash) \
+  #       --fish <(${emulator} $out/bin/kubectl-rook-ceph completion fish) \
+  #       --zsh <(${emulator} $out/bin/kubectl-rook-ceph completion zsh)
+  #     ''
+  #   );
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Krew plugin to run kubectl commands with rook-ceph";
+    mainProgram = "kubectl-rook-ceph";
+    homepage = "https://github.com/rook/kubectl-rook-ceph";
+    changelog = "https://github.com/rook/kubectl-rook-ceph/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ vinylen ];
+  };
+})
