From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-relay-fonts: wrong quotation mark position for globbing
Date: Mon, 12 May 2025 07:37:53 +0000
Message-ID: <406380.patch.146698674a6d@nixpkgs.nixlore.dev>
In-Reply-To: <406380@nixpkgs.nixlore.dev>
References: <406380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406380/commits/146698674a6d040c8aadc9963b812679048b433e
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/open-relay/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/open-relay/default.nix b/pkgs/data/fonts/open-relay/default.nix
index 15c591cab3bc..2b3b943761bc 100644
--- a/pkgs/data/fonts/open-relay/default.nix
+++ b/pkgs/data/fonts/open-relay/default.nix
@@ -22,7 +22,8 @@ let
       installPhase = ''
         runHook preInstall
 
-        install -D -m444 -t "$out/share/fonts/truetype" "${directory}/*.ttf"
+
+        install -D -m444 -t "$out/share/fonts/truetype" "${directory}/"*.ttf
         install -D -m644 -t "$out/share/doc/${finalAttrs.pname}-${finalAttrs.version}" "${directory}/OFL.txt"
 
         runHook postInstall
