From: "claes" <claes@holmerson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wg-netns: init at 2.3.4
Date: Sun, 01 Sep 2024 09:52:43 +0000
Message-ID: <338770.patch.052ae3571bac@nixpkgs.nixlore.dev>
In-Reply-To: <338770@nixpkgs.nixlore.dev>
References: <338770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338770/commits/052ae3571bac91c182c28ca75e61db1bb80360a9
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wg-netns/package.nix | 58 ++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/wg/wg-netns/package.nix

diff --git a/pkgs/by-name/wg/wg-netns/package.nix b/pkgs/by-name/wg/wg-netns/package.nix
new file mode 100644
index 000000000000..48510077f30f
--- /dev/null
+++ b/pkgs/by-name/wg/wg-netns/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  iproute2,
+  wireguard-tools,
+  socat,
+  getent,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "wg-netns";
+  version = "2.3.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dadevel";
+    repo = "wg-netns";
+    rev = "v${version}";
+    hash = "sha256-N5MY7EoskrOR3eMrt8Y2GcIJhIvyAjQyhttT/5bWhEg=";
+  };
+
+  build-system = [
+    python3.pkgs.poetry-core
+  ];
+
+  dependencies = [
+    python3.pkgs.pyyaml
+    iproute2
+    wireguard-tools
+    socat
+    getent
+  ];
+
+  postInstall = ''
+    install -Dm600 extras/wg-netns@.service -t $out/lib/systemd/system
+    substituteInPlace $out/lib/systemd/system/wg-netns@.service \
+      --replace "ExecStart=wg-netns" "ExecStart=$out/bin/wg-netns"
+    substituteInPlace $out/lib/systemd/system/wg-netns@.service \
+      --replace "ExecStop=wg-netns" "ExecStop=$out/bin/wg-netns"
+
+    install -Dm755 extras/netns-publish.sh -t $out/bin
+    wrapProgram $out/bin/netns-publish.sh --prefix PATH : ${lib.makeBinPath [ socat ]}
+  '';
+
+  meta = {
+    description = "WireGuard with Linux Network Namespaces";
+
+    longDescription = ''
+      With wg-netns you can setup Wireguard tunnels in network namespaces,
+      which then can be used by containers, systemd services etc.
+      Works similar to wg-quick and implements the steps described at wireguard.com/netns.
+    '';
+    platforms = lib.platforms.linux;
+    homepage = "https://github.com/dadevel/wg-netns";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.claes ];
+  };
+}
