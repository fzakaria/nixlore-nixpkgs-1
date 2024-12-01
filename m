From: "David Thievon" <pkfan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] backlight-control-rs: init at 1.0.0
Date: Sun, 01 Dec 2024 17:31:35 +0000
Message-ID: <360810.patch.2c4fa0b9cdd7@nixpkgs.nixlore.dev>
In-Reply-To: <360810@nixpkgs.nixlore.dev>
References: <360810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360810/commits/2c4fa0b9cdd7e4af4c53b785d2962282c8886db0
X-GitHub-Login: DOD-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding
https://github.com/DOD-101/backlight_control_rs/releases/tag/v1.0.0
since it is now ready for wide spread use and offers a nixOs alternative
to [backlight_control](https://github.com/Hendrikto/backlight_control)
on Arch linux.

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 .../ba/backlight-control-rs/package.nix       | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ba/backlight-control-rs/package.nix

diff --git a/pkgs/by-name/ba/backlight-control-rs/package.nix b/pkgs/by-name/ba/backlight-control-rs/package.nix
new file mode 100644
index 000000000000..986732c1682f
--- /dev/null
+++ b/pkgs/by-name/ba/backlight-control-rs/package.nix
@@ -0,0 +1,36 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  coreutils,
+  lib,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "backlight_control_rs";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "DOD-101";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yFQASeTmk1a9zmglE7s2Wg3EvNKeQ0qNjWvsCFLYX9U=";
+  };
+
+  cargoHash = "sha256-e6gZ8vYNzhqYbeYSS8x4YuTtaDDoZTBtuRtz32HHXS8=";
+
+  postInstall = ''
+    substituteInPlace 90-backlight.rules --replace-fail /bin ${coreutils}/bin
+    install -Dm644 ./90-backlight.rules -t $out/lib/udev/rules.d
+  '';
+
+  meta = {
+    description = "Re-written version of backlight_control with a few key improvements";
+    homepage = "https://github.com/DOD-101/backlight_control_rs";
+    mainProgram = "backlight_control_rs";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ dod-101 ];
+    platforms = lib.platforms.linux;
+  };
+}
