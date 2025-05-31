From: "Eduard Bachmakov" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_mountns: init at 0.1.1
Date: Sat, 31 May 2025 22:54:21 +0000
Message-ID: <412779.patch.5a212a94417c@nixpkgs.nixlore.dev>
In-Reply-To: <412779@nixpkgs.nixlore.dev>
References: <412779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412779/commits/5a212a94417cbec3143831ba6d7e633981c3efcd
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pam_mountns` solves the problem of unpriviledged private mount namespace
creation for session isolation.

Session isolation becomes necessary when an UID is shared. For example,
a "git" user (think git@github.com) may shared among many real users.
Isolation is achieved via other means, like SSH's `ForceCommand`. But
any number of concurrent users should not interfere with each other,
especially if their sessions involve mounting remote filesystems (e.g.
via Autofs) on shared, standard paths (e.g. ~/dest).

It could be considered a simpler, config-less, always-force-enabled
cousin of `pam_namespace(8)`.
---
 pkgs/by-name/pa/pam_mountns/package.nix | 47 +++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pa/pam_mountns/package.nix

diff --git a/pkgs/by-name/pa/pam_mountns/package.nix b/pkgs/by-name/pa/pam_mountns/package.nix
new file mode 100644
index 000000000000..ae8843758ee8
--- /dev/null
+++ b/pkgs/by-name/pa/pam_mountns/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  pam,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pam_mountns";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "eduarrrd";
+    repo = "pam_mountns";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rCXS0vSYDNBm9eBIrb5PYUB1sdUSm/O8d4z3awV+fP8=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    pam
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "PAM module to unconditionally create a mount namespace";
+    homepage = "https://github.com/eduarrrd/pam_mountns/";
+    changelog = "https://github.com/eduarrrd/pam_mountns/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ eduarrrd ];
+  };
+})
