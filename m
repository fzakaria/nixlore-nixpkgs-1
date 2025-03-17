From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kinfocenter: wrap with --inherit-argv0
Date: Mon, 17 Mar 2025 02:41:46 +0000
Message-ID: <390557.patch.14001b14fccc@nixpkgs.nixlore.dev>
In-Reply-To: <390557@nixpkgs.nixlore.dev>
References: <390557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390557/commits/14001b14fccca18e4ce86af02982c121c8825c6f
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/kinfocenter/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/plasma/kinfocenter/default.nix b/pkgs/kde/plasma/kinfocenter/default.nix
index d9a0c171dbdb..c6849d94c93e 100644
--- a/pkgs/kde/plasma/kinfocenter/default.nix
+++ b/pkgs/kde/plasma/kinfocenter/default.nix
@@ -60,6 +60,8 @@ mkKdeDerivation {
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [ libusb1 ];
 
+  qtWrapperArgs = [ "--inherit-argv0" ];
+
   # fix wrong symlink of infocenter pointing to a 'systemsettings5' binary in
   # the same directory, while it is actually located in a completely different
   # store path
