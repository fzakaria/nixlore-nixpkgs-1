From: "quinneden" <quinnyxboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] betterdisplaycli: init at v1.0.1
Date: Sat, 14 Dec 2024 06:28:24 +0000
Message-ID: <365123.patch.f0d443e3c8ba@nixpkgs.nixlore.dev>
In-Reply-To: <365123@nixpkgs.nixlore.dev>
References: <365123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365123/commits/f0d443e3c8ba2fd7dc100ecefab1d839eecd08dd
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterdisplaycli/package.nix | 39 ++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/be/betterdisplaycli/package.nix

diff --git a/pkgs/by-name/be/betterdisplaycli/package.nix b/pkgs/by-name/be/betterdisplaycli/package.nix
new file mode 100644
index 000000000000..74ce4fe27d0f
--- /dev/null
+++ b/pkgs/by-name/be/betterdisplaycli/package.nix
@@ -0,0 +1,39 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  stdenv,
+  swift,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "betterdisplaycli";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "waydabber";
+    repo = "betterdisplaycli";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-rfJDoPzIsBaKkGhgsGciErAoDycMDojxjYnT+oQZjnA=";
+  };
+
+  buildInputs = [ swift ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp betterdisplaycli $out/bin
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple CLI access for BetterDisplay";
+    homepage = "https://github.com/waydabber/betterdisplaycli";
+    license = lib.licenses.mit;
+    mainProgram = "betterdisplaycli";
+    maintainers = [ ];
+    platforms = [ "aarch64-darwin" ];
+  };
+})
