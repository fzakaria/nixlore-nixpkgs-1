From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/74] tl-optional: init at 1.1.0
Date: Fri, 30 May 2025 06:59:30 +0000
Message-ID: <412266.patch.40021ad4f21c@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/40021ad4f21cf7a1e4509787b13964e59b104d0d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tl-optional/package.nix | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/tl/tl-optional/package.nix

diff --git a/pkgs/by-name/tl/tl-optional/package.nix b/pkgs/by-name/tl/tl-optional/package.nix
new file mode 100644
index 000000000000..05a002148ccf
--- /dev/null
+++ b/pkgs/by-name/tl/tl-optional/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tl-optional";
+  version = "1.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
+  src = fetchFromGitHub {
+    owner = "TartanLlama";
+    repo = "optional";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WPTXTQmzJjAIJI1zM6svZZTO8gP/jt5xDHHRCCu9cmI=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C++11/14/17 std::optional with functional-style extensions and reference support";
+    homepage = "https://tl.tartanllama.xyz/en/latest/api/optional.html";
+    license = lib.licenses.cc0;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
