From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudpan189-go: remove
Date: Wed, 02 Apr 2025 07:17:45 +0000
Message-ID: <395402.patch.3539fffd201b@nixpkgs.nixlore.dev>
In-Reply-To: <395402@nixpkgs.nixlore.dev>
References: <395402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395402/commits/3539fffd201bd74b286c95e33c1387b735debe3f
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudpan189-go/package.nix | 51 ----------------------
 1 file changed, 51 deletions(-)
 delete mode 100644 pkgs/by-name/cl/cloudpan189-go/package.nix

diff --git a/pkgs/by-name/cl/cloudpan189-go/package.nix b/pkgs/by-name/cl/cloudpan189-go/package.nix
deleted file mode 100644
index f3259db43663..000000000000
--- a/pkgs/by-name/cl/cloudpan189-go/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  buildGo122Module,
-  lib,
-  fetchFromGitHub,
-  versionCheckHook,
-}:
-buildGo122Module rec {
-  pname = "cloudpan189-go";
-  version = "0.1.3";
-  src = fetchFromGitHub {
-    owner = "tickstep";
-    repo = "cloudpan189-go";
-    rev = "v${version}";
-    hash = "sha256-CJCTfzcLw5e41RZXhgbJhZVOP4FDDYM74Oo9my/liZk=";
-  };
-  vendorHash = "sha256-6t4wJqUGJneR6Hv7Dotr4P9MTA1oQcCe/ujDojS0g8s=";
-
-  # Dirty way to fix dependency issue
-  overrideModAttrs = _: {
-    postInstall = ''
-      sed -i '/go:linkname/d' $out/github.com/tickstep/library-go/expires/expires.go
-    '';
-  };
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
-
-  postFixup = ''
-    mv $out/bin/cloudpan189-go $out/bin/.cloudpan189-go-wrapped
-
-    cat <<EOF >$out/bin/cloudpan189-go
-    #!/bin/sh
-    export CLOUD189_CONFIG_DIR="\''${CLOUD189_CONFIG_DIR:-\''${HOME}/.config/cloudpan189-go}"
-    mkdir -p \''${CLOUD189_CONFIG_DIR}
-    exec $out/bin/.cloudpan189-go-wrapped "\$@"
-    EOF
-
-    chmod +x $out/bin/cloudpan189-go
-  '';
-
-  meta = {
-    mainProgram = "cloudpan189-go";
-    maintainers = with lib.maintainers; [ xddxdd ];
-    description = "CLI for China Telecom 189 Cloud Drive service, implemented in Go";
-    homepage = "https://github.com/tickstep/cloudpan189-go";
-    license = lib.licenses.asl20;
-  };
-}
