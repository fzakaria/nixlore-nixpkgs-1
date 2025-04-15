From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gowall: fix $HOME env to write the completion files
Date: Tue, 15 Apr 2025 04:58:04 +0000
Message-ID: <398764.patch.e03cee4a5305@nixpkgs.nixlore.dev>
In-Reply-To: <398764@nixpkgs.nixlore.dev>
References: <398764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398764/commits/e03cee4a53052564c1b2b03d4bff7c33b55e7866
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gowall need to set env $HOME to avoid this errors
---
 pkgs/by-name/go/gowall/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/gowall/package.nix b/pkgs/by-name/go/gowall/package.nix
index 66d27742d833..d65c73af404b 100644
--- a/pkgs/by-name/go/gowall/package.nix
+++ b/pkgs/by-name/go/gowall/package.nix
@@ -21,6 +21,9 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    export HOME=$TMPDIR
+    mkdir -p $HOME/.config
+
     installShellCompletion --cmd gowall \
       --bash <($out/bin/gowall completion bash) \
       --fish <($out/bin/gowall completion fish) \
