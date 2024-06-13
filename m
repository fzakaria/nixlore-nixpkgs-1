From: "trungtruong1" <truonghuytrung2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] transito: init at 0.5.0
Date: Thu, 13 Jun 2024 15:33:45 +0000
Message-ID: <319598.patch.5648f2935081@nixpkgs.nixlore.dev>
In-Reply-To: <319598@nixpkgs.nixlore.dev>
References: <319598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319598/commits/5648f293508194779ccb991c6f66185eb9be3bbd
X-GitHub-Login: trungtruong1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transito/package.nix | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/tr/transito/package.nix

diff --git a/pkgs/by-name/tr/transito/package.nix b/pkgs/by-name/tr/transito/package.nix
new file mode 100644
index 000000000000..82e65e06fa6c
--- /dev/null
+++ b/pkgs/by-name/tr/transito/package.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildGoModule
+, fetchFromSourcehut
+, pkg-config
+, vulkan-headers
+, libxkbcommon
+, wayland
+, xorg
+, libGL
+}:
+
+buildGoModule rec {
+  pname = "transito";
+  version = "0.5.0";
+
+  src = fetchFromSourcehut {
+    owner = "~mil";
+    repo = "transito";
+    rev = "v${version}";
+    hash = "sha256-EM7hnHZjchpRzjl+iCBeLqLcyZhIS2Tl9opDx/w7Dcw=";
+  };
+
+  proxyVendor = true;
+
+  vendorHash = "sha256-8GLtZxn8q0VAmgs8fwqLNriKiRr2VjgvfFx9QdR4x5I=";
+
+  doCheck = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    vulkan-headers
+    libxkbcommon
+    wayland
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXfixes
+    libGL
+  ];
+
+  ldflags = [
+    "-X git.sr.ht/~mil/transito/uipages/pageconfig.Commit=${version}"
+  ];
+
+  tags = [
+    "sqlite_math_functions"
+  ];
+
+  meta = with lib; {
+    description = "Data-provider-agnostic public transportation app";
+    homepage = "https://git.sr.ht/~mil/transito";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.trungtruong1 ];
+    mainProgram = "transito";
+    platforms = platforms.unix;
+  };
+}
