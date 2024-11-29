From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/41] nixos-rebuild-ng: use find_file in edit
Date: Fri, 29 Nov 2024 20:13:57 +0000
Message-ID: <360215.patch.02b943d57ff9@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/02b943d57ff972d21df41acca540e7bee7f0d9f5
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py       | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 3921629edd1e..b129a65d1cf3 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -69,13 +69,7 @@ def edit(flake: Flake | None, **flake_flags: Args) -> None:
         if flake_flags:
             raise NRError("'edit' does not support extra Nix flags")
         nixos_config = Path(
-            os.getenv("NIXOS_CONFIG")
-            or run_wrapper(
-                ["nix-instantiate", "--find-file", "nixos-config"],
-                stdout=PIPE,
-                check=False,
-            ).stdout.strip()
-            or "/etc/nixos/default.nix"
+            os.getenv("NIXOS_CONFIG") or find_file("nixos-config") or "/etc/nixos"
         )
         if nixos_config.is_dir():
             nixos_config /= "default.nix"
@@ -87,7 +81,7 @@ def edit(flake: Flake | None, **flake_flags: Args) -> None:
 
 
 def find_file(file: str, **nix_flags: Args) -> Path | None:
-    "Find classic Nixpkgs location."
+    "Find classic Nix file location."
     r = run_wrapper(
         ["nix-instantiate", "--find-file", file, *dict_to_flags(nix_flags)],
         stdout=PIPE,
