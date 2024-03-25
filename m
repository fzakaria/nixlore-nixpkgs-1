From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] godot3-mono.make-deps: run specific phases with genericBuld
Date: Mon, 25 Mar 2024 23:26:37 +0000
Message-ID: <299045.patch.7e7bf02660bd@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/7e7bf02660bd05b046b79413442053b713422fb9
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/3/mono/make-deps.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/godot/3/mono/make-deps.nix b/pkgs/development/tools/godot/3/mono/make-deps.nix
index e47a5a68d64b..5aa7a41a1381 100644
--- a/pkgs/development/tools/godot/3/mono/make-deps.nix
+++ b/pkgs/development/tools/godot/3/mono/make-deps.nix
@@ -37,10 +37,10 @@ godot3-mono.overrideAttrs (self: base: {
     wrkdir="$(mktemp -d)"
     trap 'rm -rf -- "$wrkdir"' EXIT
     pushd "$wrkdir" > /dev/null
-      unpackPhase
-      cd source
-      patchPhase
-      configurePhase
+      # Unpack, patch, and configure
+      phases="''${prePhases[*]-} unpackPhase patchPhase \
+        ''${preConfigurePhases[*]-} configurePhase" \
+        genericBuild
 
       # Without RestorePackagesPath set, it restores packages to a temp directory. Specifying
       # a path ensures we have a place to run nuget-to-nix.
