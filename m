From: "Michael Brantley" <brantley@flox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3: init at 1.0.8
Date: Tue, 18 Feb 2025 23:55:09 +0000
Message-ID: <383201.patch.213da5a54729@nixpkgs.nixlore.dev>
In-Reply-To: <383201@nixpkgs.nixlore.dev>
References: <383201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383201/commits/213da5a54729c8d323b4ee92681ca5ce6128ca46
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nayeko <196556004+nayeko@users.noreply.github.com>
Co-authored-by: Moraxyc <i@moraxyc.com>
---
 pkgs/by-name/t3/t3/package.nix | 38 ++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/t3/t3/package.nix

diff --git a/pkgs/by-name/t3/t3/package.nix b/pkgs/by-name/t3/t3/package.nix
new file mode 100644
index 000000000000..c1b05db9d3ce
--- /dev/null
+++ b/pkgs/by-name/t3/t3/package.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  help2man,
+  lib,
+  nix-update-script,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "t3";
+  version = "1.0.8";
+
+  src = fetchFromGitHub {
+    owner = "flox";
+    repo = "t3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SaSBFqMh6zOty0mnYL4RJxAxbB1LJusKLdMn7Atv+As=";
+  };
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "VERSION=${finalAttrs.version}"
+  ];
+  nativeBuildInputs = [ help2man ];
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Next generation tee with colorized output streams and precise time stamping";
+    homepage = "https://github.com/flox/t3";
+    changelog = "https://github.com/flox/t3/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ limeytexan ];
+    platforms = lib.platforms.unix;
+    mainProgram = "t3";
+  };
+})
