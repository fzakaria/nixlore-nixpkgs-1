From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] home-assistant-custom-components.indego: 5.5.0 -> 5.7.2
Date: Mon, 15 Jul 2024 21:57:20 +0000
Message-ID: <327487.patch.a5e3f9ca8531@nixpkgs.nixlore.dev>
In-Reply-To: <327487@nixpkgs.nixlore.dev>
References: <327487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327487/commits/a5e3f9ca8531d5061bda061356c93feca3548ca6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jm-73/Indego/releases/tag/5.7.2
---
 .../home-assistant/custom-components/indego/default.nix    | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/indego/default.nix b/pkgs/servers/home-assistant/custom-components/indego/default.nix
index 657d8b80a862..607590e5bc3d 100644
--- a/pkgs/servers/home-assistant/custom-components/indego/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/indego/default.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "jm-73";
   domain = "indego";
-  version = "5.5.0";
+  version = "5.7.2";
 
   src = fetchFromGitHub {
     owner = "jm-73";
     repo = "Indego";
     rev = "refs/tags/${version}";
-    hash = "sha256-ur6KOqU6KAseABL0ibpGJ6109wSSZq9HWSVbMIrRSqc=";
+    hash = "sha256-9q8aHbAMIA2xKhZl/CDXWSV1ylDCEVkpL8OUlELoG0Q=";
   };
 
   dependencies = [ pyindego ];
@@ -23,8 +23,7 @@ buildHomeAssistantComponent rec {
     description = "Bosch Indego lawn mower component";
     changelog = "https://github.com/jm-73/Indego/releases/tag/${version}";
     homepage = "https://github.com/jm-73/Indego";
-    # https://github.com/jm-73/pyIndego/issues/125
-    license = licenses.unfree;
+    license = licenses.asl20;
     maintainers = with maintainers; [ hexa ];
   };
 }
