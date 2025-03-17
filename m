From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] smfc: init at 4.2.1
Date: Mon, 17 Mar 2025 22:53:38 +0000
Message-ID: <390801.patch.79e23a7c3722@nixpkgs.nixlore.dev>
In-Reply-To: <390801@nixpkgs.nixlore.dev>
References: <390801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390801/commits/79e23a7c3722c924218e16973999d9c8fbacf417
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smfc/package.nix | 51 ++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/sm/smfc/package.nix

diff --git a/pkgs/by-name/sm/smfc/package.nix b/pkgs/by-name/sm/smfc/package.nix
new file mode 100644
index 000000000000..ae17941a6abe
--- /dev/null
+++ b/pkgs/by-name/sm/smfc/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  bash,
+  ipmitool,
+  smartmontools,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "smfc";
+  version = "4.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "petersulyok";
+    repo = "smfc";
+    tag = "v${version}";
+    hash = "sha256-z5SYjo6c8gXaG4Ez/Fd6RzTnGj5EloRa3NbFfKh8+qw=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [ python3Packages.pyudev ];
+
+  postInstall = ''
+    cp ipmi/*.sh $out/bin
+    substituteInPlace $out/bin/fan_measurement.sh \
+      --replace-fail "./set_ipmi_fan_level.sh" "$out/bin/set_ipmi_fan_level.sh"
+    for fn in $out/bin/*.sh; do
+      substituteInPlace $fn \
+        --replace-fail "ipmitool" "${lib.getExe ipmitool}"
+    done
+  '';
+
+  nativeCheckInputs = [
+    bash
+    ipmitool
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Super Micro Fan Control";
+    homepage = "https://github.com/petersulyok/smfc";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ poelzi ];
+    mainProgram = "smfc";
+  };
+}
