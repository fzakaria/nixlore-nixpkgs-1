From: "Danilo Reyes" <CaptainJawZ@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] webcomix: init at 3.11.0
Date: Tue, 03 Dec 2024 07:18:40 +0000
Message-ID: <361354.patch.bd9e4e5c6478@nixpkgs.nixlore.dev>
In-Reply-To: <361354@nixpkgs.nixlore.dev>
References: <361354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361354/commits/bd9e4e5c6478cbc3e36ece54da9d96b340df467d
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webcomix/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/we/webcomix/package.nix

diff --git a/pkgs/by-name/we/webcomix/package.nix b/pkgs/by-name/we/webcomix/package.nix
new file mode 100644
index 000000000000..631f648b64bb
--- /dev/null
+++ b/pkgs/by-name/we/webcomix/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "webcomix";
+  version = "3.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "J-CPelletier";
+    repo = "webcomix";
+    rev = version;
+    hash = "sha256-Y16+/9TnECMkppgI/BeAbTLWt0M4V/xn1+hM4ILp/+g=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "poetry>=1.2.0" poetry-core \
+      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api" \
+      --replace-fail 'pytest-rerunfailures = "^11.1.2"' 'pytest-rerunfailures = "14.0"'
+  '';
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    tqdm
+    scrapy
+    scrapy-splash
+    scrapy-fake-useragent
+    pytest-rerunfailures
+    docker
+  ];
+
+  pythonRelaxDeps = [
+    "pytest-rerunfailures"
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Webcomic downloader";
+    homepage = "https://github.com/J-CPelletier/webcomix";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ CaptainJawZ ];
+    mainProgram = "webcomix";
+  };
+}
