From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] await: 1.0.2 -> 1.0.5
Date: Thu, 17 Oct 2024 14:33:11 +0000
Message-ID: <349294.patch.b388e7b56592@nixpkgs.nixlore.dev>
In-Reply-To: <349294@nixpkgs.nixlore.dev>
References: <349294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349294/commits/b388e7b5659289aa7bbf51da94c509f63edd0eb9
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/await/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/await/package.nix b/pkgs/by-name/aw/await/package.nix
index 56726df19e57..ea427d012ff0 100644
--- a/pkgs/by-name/aw/await/package.nix
+++ b/pkgs/by-name/aw/await/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "await";
-  version = "1.0.2";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "slavaGanzin";
     repo = "await";
     rev = "v${version}";
-    hash = "sha256-qvSRuRLZnUptXYknyRn4GgmYtj9BnI8flN6EhadbKMw=";
+    hash = "sha256-0U9eLQDvHnRUJt46AI4bDWZfGynqjaWs9teidWP3RsA=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     install -Dm755 await -t $out/bin
     install -Dm444 LICENSE -t $out/share/licenses/await
     install -Dm444 README.md -t $out/share/doc/await
-    installShellCompletion --cmd await autocomplete.{bash,fish,zsh}
+    installShellCompletion --cmd await autocompletions/await.{bash,fish,zsh}
 
     runHook postInstall
   '';
