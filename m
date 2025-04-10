From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-settings-daemon: substitute generic "Pop theme" path
Date: Thu, 10 Apr 2025 14:26:53 +0000
Message-ID: <397690.patch.0044836aeb28@nixpkgs.nixlore.dev>
In-Reply-To: <397690@nixpkgs.nixlore.dev>
References: <397690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397690/commits/0044836aeb2880150376c14a30c3317406d0db4f
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The directory `/usr/share/sounds/Pop/` is not accessible on NixOS
because the directory `/usr` does not exist on NixOS. The package
`pop-gtk-theme` exists in nixpkgs that provides this exact "theme
sound" which upstream uses. Substitute the FHS path with the path of the
`pop-gtk-theme` package from the Nix store.
---
 pkgs/by-name/co/cosmic-settings-daemon/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index 1fea2c041514..3cdddb2bbc1b 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   stdenv,
   rustPlatform,
+  pop-gtk-theme,
   pkg-config,
   geoclue2-with-demo-agent,
   libinput,
@@ -21,6 +22,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-DtwW6RxHnNh87Xu0NCULfUsHNzYU9tHtFKE9HO3rvME=";
   };
 
+  postPatch = ''
+    substituteInPlace src/battery.rs \
+      --replace-fail '/usr/share/sounds/Pop/' '${pop-gtk-theme}/share/sounds/Pop/'
+  '';
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-lGzQBL9IXbPsaKeVHp34xkm5FnTxWvfw4wg3El4LZdA=";
 
