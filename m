From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems: don't throw if go unsupported
Date: Fri, 30 May 2025 13:02:25 +0000
Message-ID: <412336.patch.f4c841ae5ea4@nixpkgs.nixlore.dev>
In-Reply-To: <412336@nixpkgs.nixlore.dev>
References: <412336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412336/commits/f4c841ae5ea4b08546489a4d93b3ea583f3049d6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better to have a value that can actually be checked for, rather than
throwing, so optional Go support can be disabled when unsupported.
---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 6b9da270bf5f..6f5be39d29ac 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -556,7 +556,7 @@ let
                 "x86_64" = "amd64";
                 "wasm32" = "wasm";
               }
-              .${final.parsed.cpu.name} or (throw "Unknown CPU variant ${final.parsed.cpu.name} by Go");
+              .${final.parsed.cpu.name} or null;
             GOOS = if final.isWasi then "wasip1" else final.parsed.kernel.name;
 
             # See https://go.dev/wiki/GoArm
