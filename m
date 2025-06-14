From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] undmg-hdiutil: init
Date: Sat, 14 Jun 2025 11:30:14 +0000
Message-ID: <416666.patch.7b6751818a5f@nixpkgs.nixlore.dev>
In-Reply-To: <416666@nixpkgs.nixlore.dev>
References: <416666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416666/commits/7b6751818a5fe89741b0915a78992465bc10bd6f
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/undmg-hdiutil/package.nix   |  7 +++++++
 pkgs/by-name/un/undmg-hdiutil/setup-hook.sh | 10 ++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/un/undmg-hdiutil/package.nix
 create mode 100644 pkgs/by-name/un/undmg-hdiutil/setup-hook.sh

diff --git a/pkgs/by-name/un/undmg-hdiutil/package.nix b/pkgs/by-name/un/undmg-hdiutil/package.nix
new file mode 100644
index 000000000000..77a37225063c
--- /dev/null
+++ b/pkgs/by-name/un/undmg-hdiutil/package.nix
@@ -0,0 +1,7 @@
+{
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "undmg-hdiutil";
+} ./setup-hook.sh
diff --git a/pkgs/by-name/un/undmg-hdiutil/setup-hook.sh b/pkgs/by-name/un/undmg-hdiutil/setup-hook.sh
new file mode 100644
index 000000000000..0d49c7be334d
--- /dev/null
+++ b/pkgs/by-name/un/undmg-hdiutil/setup-hook.sh
@@ -0,0 +1,10 @@
+unpackCmdHooks+=(_tryUnpackDmg)
+_tryUnpackDmg() {
+  if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
+  mnt=$(TMPDIR=/tmp mktemp -d -t nix-XXXXXXXXXX)
+  /usr/bin/hdiutil attach -nobrowse -mountpoint $mnt "$curSrc"
+  mkdir source
+  cp -a $mnt/* source
+  /usr/bin/hdiutil detach $mnt -force
+  rm -rf $mnt
+}
