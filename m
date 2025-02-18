From: "Michael Brantley" <brantley@flox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracelinks: init at 1.0.1
Date: Tue, 18 Feb 2025 23:38:27 +0000
Message-ID: <383199.patch.96479fa93f02@nixpkgs.nixlore.dev>
In-Reply-To: <383199@nixpkgs.nixlore.dev>
References: <383199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383199/commits/96479fa93f02b1dceaaed6c5d04dcd07cbd6bef2
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nayeko <196556004+nayeko@users.noreply.github.com>
---
 pkgs/by-name/tr/tracelinks/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/tr/tracelinks/package.nix

diff --git a/pkgs/by-name/tr/tracelinks/package.nix b/pkgs/by-name/tr/tracelinks/package.nix
new file mode 100644
index 000000000000..f3e413b87f0c
--- /dev/null
+++ b/pkgs/by-name/tr/tracelinks/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  help2man,
+  lib,
+  nix-update-script,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tracelinks";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "flox";
+    repo = "tracelinks";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GftF2s2eRrkfzw2NpzTZ6Uhehcg2tMSOcsjHJssQJzU=";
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
+    description = "Report on symbolic links encountered in path traversals";
+    homepage = "https://github.com/flox/tracelinks";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ limeytexan ];
+    platforms = lib.platforms.unix;
+  };
+})
