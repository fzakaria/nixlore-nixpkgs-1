From: "Breland Miley" <breland@bdawg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python36Packages.memory-tempfile: init at 2.2.3, python311Packages.music-assistant: init at 2.0.7, python3Packages.music-assistant-frontend: init at 2.6.3
Date: Sat, 13 Jul 2024 18:41:40 +0000
Message-ID: <326883.patch.2bdc00d93259@nixpkgs.nixlore.dev>
In-Reply-To: <326883@nixpkgs.nixlore.dev>
References: <326883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326883/commits/2bdc00d93259d591bf1ca0b5801522b853a8f052
X-GitHub-Login: mindstorms6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../memory-tempfile/default.nix               |  51 ++++++++
 .../music-assistant-frontend/default.nix      |  30 +++++
 .../music-assistant/default.nix               | 111 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   6 +
 4 files changed, 198 insertions(+)
 create mode 100644 pkgs/development/python-modules/memory-tempfile/default.nix
 create mode 100644 pkgs/development/python-modules/music-assistant-frontend/default.nix
 create mode 100644 pkgs/development/python-modules/music-assistant/default.nix

diff --git a/pkgs/development/python-modules/memory-tempfile/default.nix b/pkgs/development/python-modules/memory-tempfile/default.nix
new file mode 100644
index 000000000000..63df43a51666
--- /dev/null
+++ b/pkgs/development/python-modules/memory-tempfile/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pythonOlder,
+  # tests
+  pytestCheckHook,
+  pytest-benchmark,
+}:
+
+buildPythonPackage rec {
+  pname = "memory-tempfile";
+  version = "2.2.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "mbello";
+    repo = "memory-tempfile";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4fz2CLkZdy2e1GwGw/afG54LkUVJ4cza70jcbX3rVlQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+    --replace poetry.masonry.api poetry.core.masonry.api \
+    --replace "poetry>=" "poetry-core>="
+  '';
+
+  # Disable the check phase
+  # Unfortunately - memory temp file wants to run tests - but not all hosts have a tmpfs file system
+  # And the test does not have the fallback feature enabled. Instead, just skip the test.
+  doCheck = false;
+
+  nativeBuildInputs = [ poetry-core ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-benchmark
+  ];
+
+  pythonImportsCheck = [ "memory_tempfile" ];
+
+  meta = with lib; {
+    description = "Helper functions to identify and use paths on the OS (Linux-only for now) where RAM-based tempfiles can be created.";
+    license = licenses.mit;
+    homepage = "https://github.com/mbello/memory-tempfile";
+  };
+}
diff --git a/pkgs/development/python-modules/music-assistant-frontend/default.nix b/pkgs/development/python-modules/music-assistant-frontend/default.nix
new file mode 100644
index 000000000000..b0e0b4352f98
--- /dev/null
+++ b/pkgs/development/python-modules/music-assistant-frontend/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "music_assistant_frontend";
+  version = "2.6.3";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version format;
+    dist = "py3";
+    python = "py3";
+    hash = "sha256-A4swDf6ojywTExsGn1V5ra7BK55p439qiKnrDpHOZMI=";
+  };
+
+  pythonImportsCheck = [ "music_assistant_frontend" ];
+
+  meta = with lib; {
+    description = "Frontend module for Music Assistant";
+    homepage = "https://github.com/music-assistant/frontend";
+    changelog = "https://github.com/music-assistant/frontend/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mindstorms6 ];
+  };
+}
diff --git a/pkgs/development/python-modules/music-assistant/default.nix b/pkgs/development/python-modules/music-assistant/default.nix
new file mode 100644
index 000000000000..cad4c14a99dd
--- /dev/null
+++ b/pkgs/development/python-modules/music-assistant/default.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  aiodns,
+  aiofiles,
+  aiohttp,
+  aioresponses,
+  aiorun,
+  aiosqlite,
+  asyncio-throttle,
+  brotli,
+  buildPythonPackage,
+  certifi,
+  colorlog,
+  cryptography,
+  eyed3,
+  faust-cchardet,
+  fetchFromGitHub,
+  isort,
+  mashumaro,
+  memory-tempfile,
+  music-assistant-frontend,
+  mypy,
+  orjson,
+  pillow,
+  pkgs,
+  poetry-core,
+  pre-commit-hooks,
+  pre-commit,
+  pylint,
+  pytest-aiohttp,
+  pytestCheckHook,
+  pythonOlder,
+  ruff,
+  setuptools,
+  shortuuid,
+  syrupy,
+  tomli,
+  unidecode,
+  zeroconf,
+}:
+
+buildPythonPackage rec {
+  pname = "music_assistant";
+  version = "2.0.7";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "server";
+    rev = "refs/tags/${version}";
+    hash = "sha256-JtdlZ3hH4fRU5TjmMUlrdSSCnLrIGCuSwSSrnLgjYEs=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "--cov" ""
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiodns
+    aiofiles
+    aiohttp
+    aiorun
+    aiosqlite
+    asyncio-throttle
+    brotli
+    certifi
+    colorlog
+    cryptography
+    mashumaro
+    memory-tempfile
+    music-assistant-frontend
+    orjson
+    pillow
+    pkgs.ffmpeg
+    shortuuid
+    unidecode
+    zeroconf
+  ];
+
+  nativeBuildInputs = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pkgs.codespell
+    pkgs.ffmpeg
+    isort
+    mypy
+    pre-commit-hooks
+    pre-commit
+    pylint
+    pytest-aiohttp
+    syrupy
+    tomli
+    ruff
+  ];
+
+  pythonImportsCheck = [ "music_assistant.server" ];
+
+  meta = with lib; {
+    description = "Module for Music Assistant";
+    homepage = "https://github.com/music-assistant/server";
+    changelog = "https://github.com/music-assistant/server/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mindstorms6 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 960a53e4f1e0..b44b51210a2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7498,6 +7498,8 @@ self: super: with self; {
 
   memory-profiler = callPackage ../development/python-modules/memory-profiler { };
 
+  memory-tempfile = callPackage ../development/python-modules/memory-tempfile { };
+
   meraki = callPackage ../development/python-modules/meraki { };
 
   mercadopago = callPackage ../development/python-modules/mercadopago { };
@@ -7963,6 +7965,10 @@ self: super: with self; {
 
   muscima = callPackage ../development/python-modules/muscima { };
 
+  music-assistant = callPackage ../development/python-modules/music-assistant { };
+
+  music-assistant-frontend = callPackage ../development/python-modules/music-assistant-frontend { };
+
   musicbrainzngs = callPackage ../development/python-modules/musicbrainzngs { };
 
   music-tag = callPackage ../development/python-modules/music-tag { };
