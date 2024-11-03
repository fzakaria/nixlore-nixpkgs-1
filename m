From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_freedv:_add_pre=E2=80=90release_version?=
Date: Sun, 03 Nov 2024 12:45:31 +0000
Message-ID: <353355.patch.792da053c895@nixpkgs.nixlore.dev>
In-Reply-To: <353355@nixpkgs.nixlore.dev>
References: <353355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353355/commits/792da053c89541889786a49583dfcafd5382874d
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f17b22d3023..ed5ad79b8b42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29305,6 +29305,13 @@ with pkgs;
     };
   };
 
+  freedv_pre = freedv.overrideAttrs (prevAttrs: {
+    version = "2.0.0-20241018";
+    src = prevAttrs.src.override {
+      hash = "sha256-ZY5k30iQ/bnyoDBiwlXPZrXkspGYvimtzwenFzQr1Nk=";
+    };
+  });
+
   freemind = callPackage ../applications/misc/freemind {
     jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
     jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
