From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backgroundremover: substitute --replace with --replace-fail
Date: Sun, 25 Aug 2024 16:01:37 +0000
Message-ID: <337276.patch.f4c63df33c8e@nixpkgs.nixlore.dev>
In-Reply-To: <337276@nixpkgs.nixlore.dev>
References: <337276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337276/commits/f4c63df33c8e8e7ca5df9a6b1185400a1fcb0c8b
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backgroundremover/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backgroundremover/package.nix b/pkgs/by-name/ba/backgroundremover/package.nix
index 3ee27b692393..1d16ec2071a7 100644
--- a/pkgs/by-name/ba/backgroundremover/package.nix
+++ b/pkgs/by-name/ba/backgroundremover/package.nix
@@ -29,7 +29,7 @@ let
 
     postPatch = ''
       substituteInPlace backgroundremover/bg.py backgroundremover/u2net/detect.py \
-        --replace 'os.path.expanduser(os.path.join("~", ".u2net", model_name + ".pth"))' "os.path.join(\"$models\", model_name + \".pth\")"
+        --replace-fail 'os.path.expanduser(os.path.join("~", ".u2net", model_name + ".pth"))' "os.path.join(\"$models\", model_name + \".pth\")"
     '';
 
     nativeBuildInputs = [ p.setuptools p.wheel ];
