From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lvm2: place profile snippets into profile.d to avoid path conflicts
Date: Sun, 12 Jan 2025 21:22:12 +0000
Message-ID: <373288.patch.9d54b7793cf0@nixpkgs.nixlore.dev>
In-Reply-To: <373288@nixpkgs.nixlore.dev>
References: <373288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373288/commits/9d54b7793cf0593f1fd4da28075b809ea08f9404
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
index b4162761f438..379d1614878e 100644
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ b/pkgs/os-specific/linux/lvm2/common.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
       "--with-default-run-dir=/run/lvm"
       "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
       "--with-systemd-run=/run/current-system/systemd/bin/systemd-run"
+      "--with-default-profile-subdir=profile.d"
     ]
     ++ lib.optionals (!enableCmdlib && !onlyLib) [
       "--bindir=${placeholder "bin"}/bin"
