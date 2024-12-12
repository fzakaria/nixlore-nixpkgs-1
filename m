From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos-rebuild-ng: WITH_NIX_2_18 should default to true
Date: Thu, 12 Dec 2024 19:41:15 +0000
Message-ID: <364698.patch.fb69f66d0c96@nixpkgs.nixlore.dev>
In-Reply-To: <364698@nixpkgs.nixlore.dev>
References: <364698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364698/commits/fb69f66d0c961c5791967b571a5f3eba34d25480
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py     | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
index 883c8b41b360..b02d918ab3b4 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
@@ -1,6 +1,9 @@
 # Build-time flags
-# Strings to avoid breaking standalone (e.g.: `python -m nixos_rebuild`) usage
+# Use strings to avoid breaking standalone (e.g.: `python -m nixos_rebuild`)
+# usage
 EXECUTABLE = "@executable@"
-WITH_NIX_2_18 = "@withNix218@" == "true"  # type: ignore
+# Use either `== "true"` if the default (e.g.: `python -m nixos_rebuld`) is
+# `False` or `!= "false"` if the default is `True`
+WITH_NIX_2_18 = "@withNix218@" != "false"  # type: ignore
 WITH_REEXEC = "@withReexec@" == "true"  # type: ignore
 WITH_SHELL_FILES = "@withShellFiles@" == "true"  # type: ignore
