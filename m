From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eaphammer: init at 1.14.1
Date: Tue, 24 Sep 2024 20:22:09 +0000
Message-ID: <344298.patch.32840a8e3271@nixpkgs.nixlore.dev>
In-Reply-To: <344298@nixpkgs.nixlore.dev>
References: <344298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344298/commits/32840a8e3271f68b2609ad37f7507e30f1ae730b
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eaphammer/package.nix | 93 +++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/ea/eaphammer/package.nix

diff --git a/pkgs/by-name/ea/eaphammer/package.nix b/pkgs/by-name/ea/eaphammer/package.nix
new file mode 100644
index 000000000000..184a69119147
--- /dev/null
+++ b/pkgs/by-name/ea/eaphammer/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  python3Packages,
+  makeWrapper,
+  apacheHttpd,
+  curl,
+  dnsmasq,
+  hcxdumptool,
+  hcxtools,
+  libnfnetlink,
+  libnl,
+  libpcap,
+  openssl,
+  pkg-config,
+  responder,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "eaphammer";
+  version = "1.14.1";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "s0lst1c3";
+    repo = "eaphammer";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-LUqUSfM4U5adOk5yaM05wTE/47iKXiA46FzSP3peivw=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    apacheHttpd
+    curl
+    dnsmasq
+    hcxdumptool
+    hcxtools
+    libnfnetlink
+    libnl
+    libpcap
+    openssl
+    responder
+  ];
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    flask
+    flask-cors
+    flask-socketio
+    gevent
+    lxml
+    pem
+    pyopenssl
+    pywebcopy
+    requests
+    scapy
+    tqdm
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    cd local/hostapd-eaphammer/hostapd
+    cp defconfig .config
+    make hostapd-eaphammer_lib
+    cd ../../..
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,share/eaphammer}
+    rm README.md *.txt
+    cp -a * $out/share/eaphammer/
+    makeWrapper ${python3}/bin/python $out/bin/eaphammer \
+      --add-flags "$out/share/eaphammer/eaphammer" \
+      --prefix PYTHONPATH : ${python3Packages.makePythonPath dependencies}
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Targeted evil twin attacks against WPA2-Enterprise networks";
+    homepage = "https://github.com/s0lst1c3/eaphammer";
+    changelog = "https://github.com/s0lst1c3/eaphammer/blob/v${version}/Changelog";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "eaphammer";
+    maintainers = with lib.maintainers; [ d3vil0p3r ];
+  };
+}
