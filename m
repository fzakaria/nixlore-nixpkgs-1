From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos-rebuild-ng: do not ignore target_host in reexec
Date: Mon, 16 Dec 2024 12:55:37 +0000
Message-ID: <365592.patch.e20247b0ecb1@nixpkgs.nixlore.dev>
In-Reply-To: <365592@nixpkgs.nixlore.dev>
References: <365592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365592/commits/e20247b0ecb147701613e8ba2e2187bf2ddad846
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py        | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 8727f77df96a..2faa0771f870 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -268,8 +268,9 @@ def reexec(
     drv = None
     attr = "config.system.build.nixos-rebuild"
     try:
-        # Need to set target_host=None, to avoid connecting to remote
-        if flake := Flake.from_arg(args.flake, None):
+        # Parsing the args here but ignore ask_sudo_password since it is not
+        # needed and we would end up asking sudo password twice
+        if flake := Flake.from_arg(args.flake, Remote.from_arg(args.target_host, None)):
             drv = nix.build_flake(attr, flake, **flake_build_flags, no_link=True)
         else:
             build_attr = BuildAttr.from_arg(args.attr, args.file)
