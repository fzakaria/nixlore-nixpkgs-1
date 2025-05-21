From: "Dev380" <49997896+Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nohang: init at 0.2.0
Date: Wed, 21 May 2025 01:44:13 +0000
Message-ID: <409254.patch.2a3d3814cfaa@nixpkgs.nixlore.dev>
In-Reply-To: <409254@nixpkgs.nixlore.dev>
References: <409254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409254/commits/2a3d3814cfaa486bb70b10060c828cba97749074
X-GitHub-Login: Dev380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nohang: use installFlags instead of manually running make

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>

nohang: fix substituteInPlace not substituting

src/* was too broad so --replace-fail made it fail since only the main
python file actually needs substituting

nohang: substitute "env" program too

nixosTests.nohang: only build test for linux

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/by-name/no/nohang/package.nix | 50 ++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/no/nohang/package.nix

diff --git a/pkgs/by-name/no/nohang/package.nix b/pkgs/by-name/no/nohang/package.nix
new file mode 100644
index 000000000000..08c6a2e99ccf
--- /dev/null
+++ b/pkgs/by-name/no/nohang/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  sudo,
+  libnotify,
+  coreutils,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nohang";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "hakavlad";
+    repo = "nohang";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aRiBGnJHdtQ5euvJ4DSuCZO5i5OJVRiCesaatrIARmg=";
+  };
+
+  postPatch = ''
+    patchShebangs src
+    substituteInPlace src/nohang \
+      --replace-fail 'notify-send' '${lib.getExe libnotify}' \
+      --replace-fail 'sudo' '${lib.getExe sudo}' \
+      --replace-fail "'env'" "'${lib.getExe' coreutils "env"}'"
+  '';
+
+  buildInputs = [ python3 ];
+
+  dontBuild = true;
+
+  installTargets = [ "base" ];
+  installFlags = [
+    "DESTDIR=${placeholder "out"}"
+    "PREFIX=/"
+    "SBINDIR=/sbin"
+    "SYSCONFDIR=/etc"
+    "SYSTEMDUNITDIR=/lib/systemd/system"
+  ];
+
+  meta = {
+    homepage = "https://github.com/hakavlad/nohang";
+    description = "Sophisticated low memory handler for Linux";
+    license = with lib.licenses; [ mit ];
+    mainProgram = "nohang";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ Dev380 ];
+  };
+})
