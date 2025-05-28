From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-check-deps: init at 0-unstable-2025-04-09
Date: Wed, 28 May 2025 01:03:30 +0000
Message-ID: <411584.patch.a5c7410e0ba8@nixpkgs.nixlore.dev>
In-Reply-To: <411584@nixpkgs.nixlore.dev>
References: <411584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411584/commits/a5c7410e0ba82993edce6f747e65fe65f579cb5f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ni/nix-check-deps/package.nix | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-check-deps/package.nix

diff --git a/pkgs/by-name/ni/nix-check-deps/package.nix b/pkgs/by-name/ni/nix-check-deps/package.nix
new file mode 100644
index 000000000000..ac14368eeee6
--- /dev/null
+++ b/pkgs/by-name/ni/nix-check-deps/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "nix-check-deps";
+  version = "0-unstable-2025-04-09";
+
+  src = fetchFromGitHub {
+    owner = "LordGrimmauld";
+    repo = "nix-check-deps";
+    rev = "263701905ec40a19c52d23d0fdceb1126e20c99e";
+    hash = "sha256-RaPk8Cd5ovskxFFvFd0+auIopCo1YHyH+6199qK+d18=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-1fazKGz3PtyTvcIW+PY/LwYc6JlErSO9ZFisTUXJdhc=";
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Scan nix packages for unused buildInputs";
+    homepage = "https://github.com/LordGrimmauld/nix-check-deps";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "nix-check-deps";
+    platforms = lib.platforms.unix;
+  };
+}
