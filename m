From: "Tom Vincent" <github@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use replace-fail
Date: Fri, 10 May 2024 13:47:45 +0000
Message-ID: <310587.patch.af0b24c83863@nixpkgs.nixlore.dev>
In-Reply-To: <310587@nixpkgs.nixlore.dev>
References: <310587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310587/commits/af0b24c83863cca062edd2657539642d0a952011
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 .../networking/instant-messengers/signal-desktop/generic.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
index c0b3c7d9f3c1..2c73686e7683 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
@@ -159,7 +159,7 @@ stdenv.mkDerivation rec {
     # Fix the desktop link
     substituteInPlace $out/share/applications/${pname}.desktop \
       --replace "/opt/${dir}/${pname}" $out/bin/${pname} \
-      --replace "StartupWMClass=Signal" "StartupWMClass=signal"
+      --replace-fail "StartupWMClass=Signal" "StartupWMClass=signal"
 
     # Note: The following path contains bundled libraries:
     # $out/lib/${dir}/resources/app.asar.unpacked/node_modules/
