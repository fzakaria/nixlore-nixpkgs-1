From: "dettlaff" <dettlaff@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] secure-delete: init at 3.1
Date: Mon, 20 Nov 2023 19:03:31 +0000
Message-ID: <268796.patch.b95bcfc55532@nixpkgs.nixlore.dev>
In-Reply-To: <268796@nixpkgs.nixlore.dev>
References: <268796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268796/commits/b95bcfc55532a0a4292982f67505e83ae7110be0
X-GitHub-Login: xdettlaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secure-delete/package.nix | 32 +++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/se/secure-delete/package.nix

diff --git a/pkgs/by-name/se/secure-delete/package.nix b/pkgs/by-name/se/secure-delete/package.nix
new file mode 100644
index 000000000000..f489ede0f97f
--- /dev/null
+++ b/pkgs/by-name/se/secure-delete/package.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, fetchurl, lib }:
+stdenv.mkDerivation rec {
+  pname = "secure-delete";
+  version = "3.1";
+  src = fetchurl {
+    url =
+      "https://github.com/hackerschoice/THC-Archive/raw/96eeadb00075097c68bc2c6d10b0a7fbd5be8fae/Tools/secure_delete-${version}.tar.gz";
+    sha256 = "1mgqvmxwy36rxjzgd1m0k0qjc7xwjs2nwc5v7gqvvwg3vk8ldn59";
+  };
+
+  patches = [
+    (fetchurl {
+      url =
+        "https://build.opensuse.org/public/source/security/secure-delete/secure-delete_3.1-5.diff?rev=4";
+      sha256 = "1ajs87lnqd3gvyj3bs9rvrsd1aa4vm01x5187mgcc5xp08l967a7";
+    })
+  ];
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/man/man1
+
+    install -m 755 sfill smem sswap srm $out/bin
+    install -m 644 sfill.1 smem.1 sswap.1 srm.1 $out/share/man/man1
+  '';
+  meta = {
+    homepage = "https://www.thc.org";
+    description = "Secure file deletion utilities";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ dettlaff ];
+  };
+}
