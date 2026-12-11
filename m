From: "Gavin Phratsachack" <37220586+gncnpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] iis-honeypot: init at 1.0.1
Date: Fri, 11 Dec 2026 19:35:56 +0000
Message-ID: <600976.patch.f1f973a3b5f0@nixpkgs.nixlore.dev>
In-Reply-To: <600976@nixpkgs.nixlore.dev>
References: <600976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600976/commits/f1f973a3b5f0ebf43b4d05d5f8fdb96242662044
X-GitHub-Login: gncnpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211193556.MM6ROl5mucaEkDiqJwvkUw5co6DGkRqMyjXziZ5Zh6A@z>

---
 pkgs/by-name/ii/iis-honeypot/package.nix | 49 ++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ii/iis-honeypot/package.nix

diff --git a/pkgs/by-name/ii/iis-honeypot/package.nix b/pkgs/by-name/ii/iis-honeypot/package.nix
new file mode 100644
index 000000000000..c37cb1fb60b0
--- /dev/null
+++ b/pkgs/by-name/ii/iis-honeypot/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  python3,
+  makeWrapper,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "iis-honeypot";
+  version = "1.0.1";
+
+  src = fetchurl {
+    url = "https://github.com/gncnpk/nemesiis-honeypot/archive/refs/tags/v${finalAttrs.version}.tar.gz";
+    hash = "sha256-XTkrNk2lwDwHFMjhWfron80nRxIn5XSEIjz570o81Fg=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 iis-honeypot.py $out/bin/iis-honeypot.py
+    install -Dm644 iisstart.png $out/share/iis-honeypot/iisstart.png
+    install -Dm644 iisstart.png $out/bin/iisstart.png
+    install -Dm644 iis-honeypot.conf.example $out/share/iis-honeypot/iis-honeypot.conf.example
+    install -Dm644 iis-honeypot.1 $out/share/man/man1/iis-honeypot.1
+    makeWrapper ${lib.getExe python3} $out/bin/iis-honeypot \
+      --add-flags $out/bin/iis-honeypot.py
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Low-interaction IIS honeypot for defensive research and detection";
+    longDescription = ''
+      Low-interaction honeypot that emulates a default Microsoft IIS site.
+      It does not run Windows, .NET, or IIS, and it never executes request
+      content. It logs every request as JSON, flags likely exploit attempts,
+      and can optionally report attacker IP addresses to AbuseIPDB and
+      Spamhaus. Reporting is off by default.
+    '';
+    homepage = "https://github.com/gncnpk/nemesiis-honeypot";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gncnpk ];
+    mainProgram = "iis-honeypot";
+    platforms = lib.platforms.all;
+  };
+})
