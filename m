From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fairseq: mark as broken
Date: Wed, 02 Apr 2025 14:26:57 +0000
Message-ID: <395501.patch.d7fe3f7d7f59@nixpkgs.nixlore.dev>
In-Reply-To: <395501@nixpkgs.nixlore.dev>
References: <395501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395501/commits/d7fe3f7d7f590ebeca305830c4f62258612a7a83
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails because it uses np.compat that is not shipped with numpy2.

Upstream runs on python3.9 and is generally mostly dead. If it ever
changes and they fix compatibility with numpy2, we may revisit this.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/python-modules/fairseq/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fairseq/default.nix b/pkgs/development/python-modules/fairseq/default.nix
index d68c8c2ebbc3..aa2932bbf91f 100644
--- a/pkgs/development/python-modules/fairseq/default.nix
+++ b/pkgs/development/python-modules/fairseq/default.nix
@@ -120,5 +120,6 @@ buildPythonPackage rec {
     platforms = platforms.linux;
     hydraPlatforms = [ ];
     maintainers = with maintainers; [ happysalada ];
+    broken = true; # requires numpy1 which is incompatible with sacrebleu depending on numpy2
   };
 }
