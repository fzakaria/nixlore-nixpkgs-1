From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kolla: init at 18.1.0
Date: Tue, 06 Aug 2024 11:03:27 +0000
Message-ID: <332693.patch.d73d70261f6b@nixpkgs.nixlore.dev>
In-Reply-To: <332693@nixpkgs.nixlore.dev>
References: <332693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332693/commits/d73d70261f6b0472f759b498b9e7af640ba8963c
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kolla/package.nix | 78 +++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/ko/kolla/package.nix

diff --git a/pkgs/by-name/ko/kolla/package.nix b/pkgs/by-name/ko/kolla/package.nix
new file mode 100644
index 000000000000..678366edb305
--- /dev/null
+++ b/pkgs/by-name/ko/kolla/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  python311Packages,
+  fetchFromGitHub,
+  bashate,
+}:
+
+let
+  pythonPackages = python311Packages;
+in
+pythonPackages.buildPythonApplication rec {
+  pname = "kolla";
+  version = "18.1.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "kolla";
+    hash = "sha256-jLD6ILihymQlWkkpGYC4OX8BKLpQurAK6Y5Xpju+QAI=";
+    rev = version;
+  };
+
+  postPatch = ''
+    substituteInPlace kolla/image/kolla_worker.py \
+      --replace-fail "os.path.join(sys.prefix, 'share/kolla')," \
+      "os.path.join(PROJECT_ROOT, '../../../share/kolla'),"
+
+    substituteInPlace test-requirements.txt \
+      --replace-fail "hacking>=3.0.1,<3.1.0" "hacking"
+
+    sed -e 's/git_info = .*/git_info = "${version}"/' -i kolla/version.py
+  '';
+
+  # fake version to make pbr.packaging happy
+  env.PBR_VERSION = version;
+
+  build-system = with pythonPackages; [
+    setuptools
+    pbr
+  ];
+
+  dependencies = with pythonPackages; [
+    docker
+    jinja2
+    oslo-config
+    gitpython
+    podman
+  ];
+
+  postInstall = ''
+    cp kolla/template/repos.yaml $out/${pythonPackages.python.sitePackages}/kolla/template/
+  '';
+
+  nativeCheckInputs = with pythonPackages; [
+    testtools
+    stestr
+    oslotest
+    hacking
+    coverage
+    bashate
+  ];
+
+  # Tests output a few exceptions but still succeed
+  checkPhase = ''
+    runHook preCheck
+    stestr run
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Provides production-ready containers and deployment tools for operating OpenStack clouds";
+    mainProgram = "kolla-build";
+    homepage = "https://opendev.org/openstack/kolla";
+    license = licenses.asl20;
+    maintainers = teams.openstack.members ++ [ maintainers.astro ];
+  };
+}
