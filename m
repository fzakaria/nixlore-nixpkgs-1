From: "Merlin Humml" <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lace: init at 1.4.2
Date: Tue, 01 Oct 2024 13:14:54 +0000
Message-ID: <345703.patch.2ba49ec53049@nixpkgs.nixlore.dev>
In-Reply-To: <345703@nixpkgs.nixlore.dev>
References: <345703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345703/commits/2ba49ec53049b409a6293e174eb3eeac1130a70a
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lace/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/la/lace/package.nix

diff --git a/pkgs/by-name/la/lace/package.nix b/pkgs/by-name/la/lace/package.nix
new file mode 100644
index 000000000000..f7aa8737ba65
--- /dev/null
+++ b/pkgs/by-name/la/lace/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lace";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "trolando";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-yWlRkEvR7k322MlZVj5X062TsuSquPQd4TmFv7ufUc4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "Implementation of work-stealing in C";
+    homepage = "https://github.com/trolando/lace";
+    maintainers = [ maintainers.mgttlinger ];
+    license = licenses.asl20;
+    platforms = with platforms; linux ++ darwin ++ windows;
+  };
+}
