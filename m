From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] i3-back: init at 0.3.2
Date: Fri, 04 Oct 2024 18:01:32 +0000
Message-ID: <346484.patch.89a545239524@nixpkgs.nixlore.dev>
In-Reply-To: <346484@nixpkgs.nixlore.dev>
References: <346484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346484/commits/89a545239524257f832e709a7932e2204b2497a6
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add i3-back, a i3/Sway utility to go back to the last focused window.
Link: https://github.com/Cretezy/i3-back
---
 pkgs/by-name/i3/i3-back/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/i3/i3-back/package.nix

diff --git a/pkgs/by-name/i3/i3-back/package.nix b/pkgs/by-name/i3/i3-back/package.nix
new file mode 100644
index 000000000000..fac060fe0b44
--- /dev/null
+++ b/pkgs/by-name/i3/i3-back/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  testers,
+  i3-back,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "i3-back";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "Cretezy";
+    repo = "i3-back";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-xGfX7ttWrcIVhy+MkR5RZr2DCAwIKwGu7zkafHcrjaE=";
+  };
+
+  # The tool needs a nightly compiler.
+  RUSTC_BOOTSTRAP = 1;
+
+  cargoHash = "sha256-Ot8f/58bAlpDSB11l14paCx2yjVoAYaHVIXaOzT1z/c=";
+
+  passthru.tests.version = testers.testVersion { package = i3-back; };
+
+  meta = {
+    description = "An i3/Sway utility to switch focus to your last focused window.";
+    homepage = "https://github.com/Cretezy/i3-back";
+    changelog = "https://github.com/Cretezy/i3-back/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gabyx ];
+    platforms = lib.platforms.linux;
+    mainProgram = "i3-back";
+  };
+}
