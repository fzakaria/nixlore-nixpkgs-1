From: "Rishik-Y" <73787402+Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yang-rs: init at 0.13.0
Date: Wed, 19 Mar 2025 09:37:51 +0000
Message-ID: <391234.patch.5ee39397da1e@nixpkgs.nixlore.dev>
In-Reply-To: <391234@nixpkgs.nixlore.dev>
References: <391234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391234/commits/5ee39397da1e283c8e15c7af9b018cf5e3cf07aa
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yang-rs/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ya/yang-rs/package.nix

diff --git a/pkgs/by-name/ya/yang-rs/package.nix b/pkgs/by-name/ya/yang-rs/package.nix
new file mode 100644
index 000000000000..47e48c0b44e3
--- /dev/null
+++ b/pkgs/by-name/ya/yang-rs/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libyang,
+  libclang,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "yang-rs";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "Rishik-Y";
+    repo = "yang-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RsscEnB7LQDOXrrvt341EQZY9Eot6NZw9rgoVGEG1Tw=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-BoXovgMDbJisQNT0DvZc+FaBVW4SZX7oi7PtcMbgKhA=";
+
+  nativeBuildInputs = [
+    pkg-config
+    libclang
+  ];
+  buildInputs = [
+    libyang
+  ];
+
+  env.LIBCLANG_PATH = "${lib.getLib libclang}/lib";
+
+  meta = {
+    description = "Rust bindings for the libyang library";
+    homepage = "https://github.com/holo-routing/yang-rs";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ Rishik-Y ];
+  };
+})
