From: "jthulhu" <adrien.lc.mathieu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snow-plow: init at 0.1.0
Date: Thu, 26 Dec 2024 09:04:17 +0000
Message-ID: <368273.patch.41ba76ce7834@nixpkgs.nixlore.dev>
In-Reply-To: <368273@nixpkgs.nixlore.dev>
References: <368273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368273/commits/41ba76ce7834b67a67ee6773b48d5fe025b24ba4
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snow-plow/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/sn/snow-plow/package.nix

diff --git a/pkgs/by-name/sn/snow-plow/package.nix b/pkgs/by-name/sn/snow-plow/package.nix
new file mode 100644
index 000000000000..ef333a057739
--- /dev/null
+++ b/pkgs/by-name/sn/snow-plow/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "snow-plow";
+  version = "0.1.0";
+  src = fetchFromGitHub {
+    owner = "JeanCASPAR";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-8S47yuG0xaKxBE8hVt3C6R7Bes6I/ambRwY0nqMyzfY=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    mkdir $out/artifacts
+    pushd $out/artifacts
+
+    $out/bin/snow-plow gen-man
+    for shell in bash fish zsh; do
+      $out/bin/snow-plow gen-completion $shell
+    done
+    popd
+
+    installManPage $out/artifacts/*.1
+    installShellCompletion \
+      --cmd snow-plow \
+      --bash $out/artifacts/snow-plow.bash \
+      --fish $out/artifacts/snow-plow.fish \
+      --zsh $out/artifacts/_snow-plow
+
+    rm -r $out/artifacts
+  '';
+
+  cargoHash = "sha256-y8o3rn6+0Q/mDfi31sPYGynp4kMF5yFAWYp6vQgQEJc=";
+
+  meta = {
+    description = "Utility to update several flakes with one command, to improve sharing of dependencies on your computer";
+    homepage = "https://github.com/JeanCASPAR/snow-plow";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jthulhu ];
+    mainProgram = "snow-plow";
+  };
+}
