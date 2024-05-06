From: "fedx" <fedx-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprnotify: init at version 0.6.2
Date: Mon, 06 May 2024 13:52:27 +0000
Message-ID: <309568.patch.f481bb93be2f@nixpkgs.nixlore.dev>
In-Reply-To: <309568@nixpkgs.nixlore.dev>
References: <309568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309568/commits/f481bb93be2f044f877aa5f97eb75bfa6e6eb93a
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyprnotify: init at version 0.6.2

hyprnotify: init at version 0.6.2

hyprnotify: init at version 0.6.2

Update pkgs/by-name/hy/hyprnotify/package.nix

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>

hyprnotify: init at version 0.6.2

hyprnotify: init at version 0.6.2

hyprnotify: init at version 0.6.2
---
 pkgs/by-name/hy/hyprnotify/package.nix | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprnotify/package.nix

diff --git a/pkgs/by-name/hy/hyprnotify/package.nix b/pkgs/by-name/hy/hyprnotify/package.nix
new file mode 100644
index 000000000000..cfdfde445000
--- /dev/null
+++ b/pkgs/by-name/hy/hyprnotify/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, pkg-config
+, alsa-lib
+}:
+
+buildGoModule rec {
+  pname = "hyprnotify";
+  version = "0.6.2";
+
+  src = fetchFromGitHub {
+    owner = "codelif";
+    repo = "hyprnotify";
+    rev = "v${version}";
+    hash = "sha256-dAclsaY8gjHFyWe1/df98Tz5a1tJTZz2xvx8CZv1Q6Q=";
+  };
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    alsa-lib
+  ];
+
+  vendorHash = "sha256-AZDtaiSNq7em876Q9f+YeDxboqVwA8IE9dDM6zggFXs=";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta =  {
+    description = "DBus Implementation of Freedesktop Notification spec for 'hyprctl notify";
+    homepage = "https://github.com/codelif/hyprnotify";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fedx-sudo ];
+    mainProgram = "hyprnotify";
+  };
+}
+
