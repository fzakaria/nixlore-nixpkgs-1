From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ufetch: 0.3 -> 0.4
Date: Sun, 24 Nov 2024 03:30:55 +0000
Message-ID: <358611.patch.7e7d48390e8b@nixpkgs.nixlore.dev>
In-Reply-To: <358611@nixpkgs.nixlore.dev>
References: <358611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358611/commits/7e7d48390e8b65b898858ce8a0a15f22d588875a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../0001-optimize-packages-command.patch      | 20 -------------------
 pkgs/by-name/uf/ufetch/package.nix            |  6 ++----
 2 files changed, 2 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/uf/ufetch/0001-optimize-packages-command.patch

diff --git a/pkgs/by-name/uf/ufetch/0001-optimize-packages-command.patch b/pkgs/by-name/uf/ufetch/0001-optimize-packages-command.patch
deleted file mode 100644
index e303db4968a8..000000000000
--- a/pkgs/by-name/uf/ufetch/0001-optimize-packages-command.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/ufetch-nixos b/ufetch-nixos
-index 2ca8f9d..5102cd7 100755
---- a/ufetch-nixos
-+++ b/ufetch-nixos
-@@ -9,9 +9,14 @@ host="$(hostname)"
- os="$(nixos-version)"
- kernel="$(uname -sr)"
- uptime="$(uptime | awk -F, '{sub(".*up ",x,$1);print $1}' | sed -e 's/^[ \t]*//')"
--packages="$(ls -d -1 /nix/store/*/ | wc -l)"
- shell="$(basename "${SHELL}")"
-
-+for profile in $NIX_PROFILES; do
-+	if [ -d "$profile" ]; then
-+		packages="$((packages + $( (nix-store -q --requisites "$profile" 2>/dev/null || true) | wc -l)))"
-+	fi
-+done
-+
- ## UI DETECTION
-
- parse_rcs() {
diff --git a/pkgs/by-name/uf/ufetch/package.nix b/pkgs/by-name/uf/ufetch/package.nix
index 4e8e3311467a..7241450b9cc4 100644
--- a/pkgs/by-name/uf/ufetch/package.nix
+++ b/pkgs/by-name/uf/ufetch/package.nix
@@ -9,17 +9,15 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ufetch";
-  version = "0.3";
+  version = "0.4";
 
   src = fetchFromGitLab {
     owner = "jschx";
     repo = "ufetch";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1LtVCJrkdI2AUdF5d/OBCoSqjlbZI810cxtcuOs/YWs=";
+    hash = "sha256-icrf7OjDageBRSBD40wX2ZzCvB6T5n0jgd5aRROGqCA=";
   };
 
-  patches = [ ./0001-optimize-packages-command.patch ];
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin $out/share/licenses/${finalAttrs.pname}
