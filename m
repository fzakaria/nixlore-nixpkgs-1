From: "uncenter" <47499684+uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-your-shell: modernize & cleanup
Date: Fri, 27 Sep 2024 01:08:44 +0000
Message-ID: <344766.patch.0068504cf1e9@nixpkgs.nixlore.dev>
In-Reply-To: <344766@nixpkgs.nixlore.dev>
References: <344766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344766/commits/0068504cf1e92524f7a5337ad3266c7f1786595e
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-your-shell/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nix-your-shell/package.nix b/pkgs/by-name/ni/nix-your-shell/package.nix
index 8219533474ce..ed007d20a686 100644
--- a/pkgs/by-name/ni/nix-your-shell/package.nix
+++ b/pkgs/by-name/ni/nix-your-shell/package.nix
@@ -10,19 +10,20 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "MercuryTechnologies";
-    repo = pname;
+    repo = "nix-your-shell";
     rev = "v${version}";
     hash = "sha256-FjGjLq/4qeZz9foA7pfz1hiXvsdmbnzB3BpiTESLE1c=";
   };
 
   cargoHash = "sha256-2NgN2/dr48ogkcjOq6UE4jDQBeewceWzdpRlXqi744s=";
 
-  meta = with lib; {
+  meta = {
     mainProgram = "nix-your-shell";
     description = "`nix` and `nix-shell` wrapper for shells other than `bash`";
     homepage = "https://github.com/MercuryTechnologies/nix-your-shell";
-    license = [ licenses.mit ];
-    maintainers = [ maintainers._9999years ];
+    changelog = "https://github.com/MercuryTechnologies/nix-your-shell/releases/tags/v${version}";
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [ _9999years ];
   };
 
   passthru.updateScript = nix-update-script { };
