From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] netmaker-ui: init at unstable-2024-01-26
Date: Thu, 25 Jan 2024 13:36:37 +0000
Message-ID: <283768.patch.77e3a1e8bc14@nixpkgs.nixlore.dev>
In-Reply-To: <283768@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768/commits/77e3a1e8bc14f47c262e2337e0eefe6bb7f28a10
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses unstable because the SSO feature wouldn't work without it.
Can be switched after https://github.com/gravitl/netmaker-ui-2/commit/143ea10fd913cc01fcc9c82b088a37dccdaff438 lands in a release
---
 pkgs/by-name/ne/netmaker-ui/package.nix | 34 +++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ne/netmaker-ui/package.nix

diff --git a/pkgs/by-name/ne/netmaker-ui/package.nix b/pkgs/by-name/ne/netmaker-ui/package.nix
new file mode 100644
index 000000000000..b0ed052db847
--- /dev/null
+++ b/pkgs/by-name/ne/netmaker-ui/package.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, nix-update-script
+}:
+buildNpmPackage rec {
+  pname = "netmaker-ui";
+  version = "unstable-2024-01-26";
+
+  src = fetchFromGitHub {
+    owner = "gravitl";
+    repo = "netmaker-ui-2";
+    rev = "65058e5b1c945c19b406864bb0c721830821edfb";
+    hash = "sha256-eoOPe7/o41uGyp5xkQ/Jrhz9LRaXh7O5jIJJmZuLJog=";
+  };
+  npmDepsHash = "sha256-cF0WQtX1P0ZmU8g4mUbdgKTFtTorURPLd2Qst8jxCZo=";
+
+  installPhase = ''
+    mkdir -p "$out/var"
+    mv dist "$out/var/www"
+  '';
+
+  passthru.updateScript = nix-update-script {
+    # TODO: disable after the commit lands in a release https://github.com/gravitl/netmaker-ui-2/commit/143ea10fd913cc01fcc9c82b088a37dccdaff438
+    extraArgs = [ "--version=branch=develop" ];
+  };
+  meta = {
+    description = "WireGuard automation from homelab to enterprise - web assets";
+    homepage = "https://netmaker.io";
+    changelog = "https://github.com/gravitl/netmaker-ui-2/-/releases/v${version}";
+    license = lib.licenses.sspl;
+    maintainers = with lib.maintainers; [ nazarewk ];
+  };
+}
