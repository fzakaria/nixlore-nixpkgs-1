From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] plasticscm-client-core: init at 11.0.16.9791
Date: Fri, 13 Jun 2025 12:50:38 +0000
Message-ID: <416436.patch.383d3ffaf338@nixpkgs.nixlore.dev>
In-Reply-To: <416436@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436/commits/383d3ffaf338987eaeef6aa82b30e84a633a2a4a
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plasticscm-client-core/package.nix     | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasticscm-client-core/package.nix

diff --git a/pkgs/by-name/pl/plasticscm-client-core/package.nix b/pkgs/by-name/pl/plasticscm-client-core/package.nix
new file mode 100644
index 000000000000..a6bb4b0e78df
--- /dev/null
+++ b/pkgs/by-name/pl/plasticscm-client-core/package.nix
@@ -0,0 +1,47 @@
+{
+  buildFHSEnv,
+  extraLibs ? _: [ ],
+  extraPkgs ? _: [ ],
+  libgcc,
+  libz,
+  plasticscm-client-core-unwrapped,
+}:
+buildFHSEnv {
+  pname = "plasticscm-client-core";
+  inherit (plasticscm-client-core-unwrapped) version meta;
+
+  runScript = "/usr/bin/cm";
+
+  targetPkgs =
+    pkgs:
+    [
+      plasticscm-client-core-unwrapped
+    ]
+    ++ extraPkgs pkgs;
+
+  multiPkgs =
+    pkgs:
+    with pkgs;
+    [
+      # Dependencies from the Debian package
+      glibc.out
+      libgcc.lib
+      libz
+      krb5.lib
+      lttng-ust.out
+      openssl_3.out
+      icu76
+
+      # Transitive dependencies from the Debian package
+      libidn2.out
+      libunistring
+      e2fsprogs.out
+      keyutils.lib
+      numactl.out
+    ]
+    ++ extraLibs pkgs;
+
+  extraInstallCommands = ''
+    mv $out/bin/plasticscm-client-core $out/bin/cm
+  '';
+}
