From: "Erno Hopearuoho" <erno.hopearuoho@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] coroot: init at 1.5.8
Date: Tue, 15 Oct 2024 09:47:12 +0000
Message-ID: <348746.patch.bf9302ad5f3e@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746/commits/bf9302ad5f3e62b3250c6ba7284cad499f16d262
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coroot/package.nix | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/co/coroot/package.nix

diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
new file mode 100644
index 000000000000..89c986323b1e
--- /dev/null
+++ b/pkgs/by-name/co/coroot/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  fetchpatch,
+  pkg-config,
+  nodejs,
+  npmHooks,
+  lz4,
+}:
+
+buildGoModule rec {
+  pname = "coroot";
+  version = "1.5.8";
+
+  src = fetchFromGitHub {
+    owner = "coroot";
+    repo = "coroot";
+    rev = "v${version}";
+    hash = "sha256-c8i+JtmUzq8lsRU8NpR4p1EXtIljYs1uZAq3O5fMqa4=";
+  };
+  # github.com/grafana/pyroscope-go/godeltaprof 0.1.6 is broken on go 1.23
+  # use patch from https://github.com/coroot/coroot/pull/357 until it gets fixed
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/coroot/coroot/commit/9bf6ac0ad4dfaa7f13e6d9b5ce5e331d1478aafc.patch";
+      hash = "sha256-5otqdYyQ57sNjF84CRgx0wcztsRdTdsNuhEkvGyw7UE=";
+    })
+  ];
+
+  vendorHash = "sha256-W0UNw8FEIHDKQDCjBryDSJB/UhNyAtMxC6A/9lr79sg=";
+  npmDeps = fetchNpmDeps {
+    src = "${src}/front";
+    hash = "sha256-inZV+iv837+7ntBae/oLSNLxpzoqEcJNPNdBE+osJHQ=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+  buildInputs = [ lz4 ];
+
+  overrideModAttrs = oldAttrs: {
+    nativeBuildInputs = lib.remove npmHooks.npmConfigHook oldAttrs.nativeBuildInputs;
+    preBuild = null;
+  };
+
+  npmRoot = "front";
+  preBuild = ''
+    npm --prefix="$npmRoot" run build-prod
+  '';
+
+  meta = {
+    description = "Open-source APM & Observability tool";
+    homepage = "https://coroot.com";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ errnoh ];
+    mainProgram = "coroot";
+  };
+}
