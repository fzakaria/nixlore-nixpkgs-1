From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] argocd: add updateScript
Date: Sat, 26 Apr 2025 13:31:59 +0000
Message-ID: <402029.patch.0c5cbd76d680@nixpkgs.nixlore.dev>
In-Reply-To: <402029@nixpkgs.nixlore.dev>
References: <402029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402029/commits/0c5cbd76d68070160825501229153d6e8ba3c962
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argocd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index 9a28932443ce..b6ec6f336c7e 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -67,6 +67,8 @@ buildGoModule rec {
       --zsh <($out/bin/argocd completion zsh)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Declarative continuous deployment for Kubernetes";
     mainProgram = "argocd";
@@ -77,6 +79,7 @@ buildGoModule rec {
       shahrukh330
       bryanasdev000
       qjoly
+      FKouhai
     ];
   };
 }
