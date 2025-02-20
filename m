From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pen: init at 0.34.1
Date: Thu, 20 Feb 2025 12:41:13 +0000
Message-ID: <383640.patch.178b54e77862@nixpkgs.nixlore.dev>
In-Reply-To: <383640@nixpkgs.nixlore.dev>
References: <383640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383640/commits/178b54e778626494f01660bfc8500e97903e59ef
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pen/package.nix | 48 +++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/pe/pen/package.nix

diff --git a/pkgs/by-name/pe/pen/package.nix b/pkgs/by-name/pe/pen/package.nix
new file mode 100644
index 000000000000..9a7d2c1b65ee
--- /dev/null
+++ b/pkgs/by-name/pe/pen/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+  geoip,
+  openssl,
+  cacert,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pen";
+  version = "0.34.1";
+
+  src = fetchzip {
+    url = "https://siag.nu/pub/pen/pen-${finalAttrs.version}.tar.gz";
+    hash = "sha256-XNHUUGPv0Tf04pLKQo5j4W0XegP8KOiwdyyr8fko6vs=";
+  };
+
+  buildInputs = [
+    geoip
+    openssl
+  ];
+
+  configureFlags = [
+    "--with-ssl=${cacert}/etc/ssl"
+    "--with-geoip"
+    "--prefix=${placeholder "out"}"
+  ];
+
+  meta = {
+    license = lib.licenses.gpl2Plus;
+    homepage = "http://siag.nu/pen";
+    downloadPage = "https://siag.nu/pub/pen/";
+    changelog = "https://github.com/UlricE/pen/blob/master/ChangeLog";
+    mainProgram = "pen";
+    platforms = lib.platforms.unix;
+    description = "Load balancer for UDP and TCP-based protocols";
+    longDescription = ''
+      This is pen, a load balancer for udp and tcp based protocols such as
+      dns, http or smtp. It allows several servers to appear as one to the
+      outside and automatically detects servers that are down and distributes
+      clients among the available servers. This gives high availability and
+      scalable performance.
+    '';
+    maintainers = with lib.maintainers; [
+      griffi-gh
+    ];
+  };
+})
