From: "Florens Pauwels" <github@florens.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] repak: init at 0.2.2
Date: Thu, 29 Aug 2024 18:11:18 +0000
Message-ID: <338242.patch.b3ee3dcf43b0@nixpkgs.nixlore.dev>
In-Reply-To: <338242@nixpkgs.nixlore.dev>
References: <338242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338242/commits/b3ee3dcf43b0e6b173df7cf3266d1f80c66e65f6
X-GitHub-Login: florensie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repak/package.nix | 34 +++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/re/repak/package.nix

diff --git a/pkgs/by-name/re/repak/package.nix b/pkgs/by-name/re/repak/package.nix
new file mode 100644
index 000000000000..dd52b9858f0c
--- /dev/null
+++ b/pkgs/by-name/re/repak/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "repak";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "trumank";
+    repo = "repak";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-nl05EsR52YFSR9Id3zFynhrBIvaqVwUOdjPlSp19Gcc=";
+  };
+
+  cargoHash = "sha256-4RA3Nv4Wes3etrnZSnHRjJ3ukA6stJXDj3ftaCxGwuY=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unreal Engine .pak file library and CLI in rust";
+    homepage = "https://github.com/trumank/repak";
+    changelog = "https://github.com/trumank/repak/releases/tag/v${version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ florensie ];
+    mainProgram = "repak";
+  };
+}
