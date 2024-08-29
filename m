From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ac-library: init at 1.5.1
Date: Thu, 29 Aug 2024 01:28:39 +0000
Message-ID: <338071.patch.3505c3745a34@nixpkgs.nixlore.dev>
In-Reply-To: <338071@nixpkgs.nixlore.dev>
References: <338071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338071/commits/3505c3745a342570137d23404d9e1cf2f99d934b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/ac-library/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ac/ac-library/package.nix

diff --git a/pkgs/by-name/ac/ac-library/package.nix b/pkgs/by-name/ac/ac-library/package.nix
new file mode 100644
index 000000000000..6e3cebd0becd
--- /dev/null
+++ b/pkgs/by-name/ac/ac-library/package.nix
@@ -0,0 +1,49 @@
+{
+  fetchFromGitHub,
+  stdenv,
+  lib,
+  python3,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ac-library";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "atcoder";
+    repo = "ac-library";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-AIqG98c1tcxxhYcX+NSf6Rw3onw61T5NTZtqQzT9jls=";
+  };
+
+  outputs = [
+    "dev"
+    "out"
+  ];
+
+  buildInputs = [
+    python3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d $dev/include/atcoder
+    install -m644 atcoder/* $dev/include/atcoder/
+    install -Dm755 expander.py $out/bin/expander
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Official library of AtCoder";
+    homepage = "https://github.com/atcoder/ac-library";
+    license = lib.licenses.cc0;
+    changelog = "https://github.com/atcoder/ac-library/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.all;
+  };
+})
