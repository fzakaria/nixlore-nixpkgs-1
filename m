From: "Scott Windsor" <swindsor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-co-author: init at 0.2.0
Date: Sun, 14 Apr 2024 23:10:36 +0000
Message-ID: <304123.patch.cbcc0bb228e5@nixpkgs.nixlore.dev>
In-Reply-To: <304123@nixpkgs.nixlore.dev>
References: <304123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304123/commits/cbcc0bb228e5a4b9a37c50e252b23c769fbeee71
X-GitHub-Login: sentientmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-co-author/package.nix | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-co-author/package.nix

diff --git a/pkgs/by-name/gi/git-co-author/package.nix b/pkgs/by-name/gi/git-co-author/package.nix
new file mode 100644
index 000000000000..102a6b50f66a
--- /dev/null
+++ b/pkgs/by-name/gi/git-co-author/package.nix
@@ -0,0 +1,38 @@
+{ bash
+, lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, pkgs
+, pkg-config
+,
+}:
+stdenv.mkDerivation rec {
+  pname = "git-co-author";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jamesjoshuahill";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-IdVpWVLfS3Xa2+pSwIKz6qeqETnu1Au+bCFaeyepC94=";
+  };
+
+  buidInputs = [ bash ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp git-co-author $out/bin
+    wrapProgram $out/bin/git-co-author \
+      --prefix PATH : ${lib.makeBinPath [bash]}
+  '';
+
+  meta = with lib; {
+    description = "Easily use 'Co-authored-by' trailers in the commit template";
+    homepage = "https://github.com/jamesjoshuahill/git-co-author";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ sentientmonkey ];
+    mainProgram = "git-co-author";
+  };
+}
