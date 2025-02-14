From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: fix output
Date: Fri, 14 Feb 2025 18:07:07 +0000
Message-ID: <382106.patch.a7d1949c4f96@nixpkgs.nixlore.dev>
In-Reply-To: <382106@nixpkgs.nixlore.dev>
References: <382106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382106/commits/a7d1949c4f9621b8f21a18cbdfb026d3413a7d4d
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 7709f1af8742..eb0ca890fa45 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -496,7 +496,7 @@ def execute(argv: list[str]) -> None:
             # Print only the result to stdout to make it easier to script
             def print_result(msg: str, result: str | Path) -> None:
                 print(msg, end=" ", file=sys.stderr, flush=True)
-                print(result, flush=True)
+                print(result, file=sys.stderr, flush=True)
 
             match action:
                 case Action.SWITCH | Action.BOOT | Action.TEST | Action.DRY_ACTIVATE:
