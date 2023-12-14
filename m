From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] openbb-terminal: init at 3.2.4
Date: Thu, 14 Dec 2023 04:30:27 +0000
Message-ID: <274139.patch.5fc1f4105d89@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/5fc1f4105d89bc988d7e4de7341cfbb30a269bdb
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-check-if-directory-exists.patch      |  34 ++++++
 pkgs/by-name/op/openbb-terminal/package.nix   | 100 ++++++++++++++++++
 2 files changed, 134 insertions(+)
 create mode 100644 pkgs/by-name/op/openbb-terminal/0001-check-if-directory-exists.patch
 create mode 100644 pkgs/by-name/op/openbb-terminal/package.nix

diff --git a/pkgs/by-name/op/openbb-terminal/0001-check-if-directory-exists.patch b/pkgs/by-name/op/openbb-terminal/0001-check-if-directory-exists.patch
new file mode 100644
index 000000000000..7d9d88e85a32
--- /dev/null
+++ b/pkgs/by-name/op/openbb-terminal/0001-check-if-directory-exists.patch
@@ -0,0 +1,34 @@
+From daadf57d82c9e818975e1ba953fef5e7225559bc Mon Sep 17 00:00:00 2001
+From: techknowlogick <techknowlogick@gitea.com>
+Date: Fri, 15 Dec 2023 13:33:25 -0500
+Subject: [PATCH] check if directory exists
+
+---
+ openbb_terminal/terminal_helper.py | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/openbb_terminal/terminal_helper.py b/openbb_terminal/terminal_helper.py
+index 9c3b062d71..9de5f59f24 100644
+--- a/openbb_terminal/terminal_helper.py
++++ b/openbb_terminal/terminal_helper.py
+@@ -21,7 +21,7 @@ from packaging import version
+ import openbb_terminal.core.session.local_model as Local
+ from openbb_terminal import thought_of_the_day as thought
+ from openbb_terminal.base_helpers import load_env_files
+-from openbb_terminal.core.config.paths import HIST_FILE_PATH, SETTINGS_ENV_FILE
++from openbb_terminal.core.config.paths import HIST_FILE_PATH, SETTINGS_ENV_FILE, SETTINGS_DIRECTORY
+ from openbb_terminal.core.plots.backend import plots_backend
+ from openbb_terminal.core.session.constants import BackendEnvironment
+ from openbb_terminal.core.session.current_system import get_current_system
+@@ -459,6 +459,8 @@ def first_time_user() -> bool:
+     bool
+         Whether or not the user is a first time user
+     """
++    SETTINGS_DIRECTORY.mkdir(exist_ok=True)
++    SETTINGS_ENV_FILE.touch()
+     if SETTINGS_ENV_FILE.stat().st_size == 0:
+         set_preference("PREVIOUS_USE", True)
+         write_to_dotenv("OPENBB_PREVIOUS_USE", "True")
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/op/openbb-terminal/package.nix b/pkgs/by-name/op/openbb-terminal/package.nix
new file mode 100644
index 000000000000..f941119ebd4f
--- /dev/null
+++ b/pkgs/by-name/op/openbb-terminal/package.nix
@@ -0,0 +1,100 @@
+{ lib, stdenv, fetchFromGitHub, fetchurl, python3Packages, python3 }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "openbb-terminal";
+  version = "3.2.4";
+  pyproject = true;
+
+  disabled = python3Packages.pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "OpenBB-finance";
+    repo = "OpenBBTerminal";
+    rev = "v${version}";
+    hash = "sha256-beUSV0ieLePgTC+PP66C+/ZscREFT3p/3Q3aTpkRvxk=";
+  };
+
+  prePatch = ''
+    # remove hardcoded setuptools version
+    substituteInPlace pyproject.toml \
+      --replace 'setuptools = "<65.5.0"' 'setuptools = "*"' \
+      --replace 'requires = ["setuptools<65.5.0", "poetry-core>=1.0.0"]' 'requires = ["poetry-core>=1.0.0"]'
+
+    # fix bs4 import
+    substituteInPlace pyproject.toml \
+      --replace "bs4" "beautifulsoup4"
+
+    # add in empty env vars files, otherwise app will try to write to read-only dir
+    echo "" > .env
+    echo "" > openbb_terminal/.env
+    substituteInPlace openbb_terminal/core/config/paths_helper.py \
+      --replace "SETTINGS_ENV_FILE," "" \
+      --replace "REPOSITORY_ENV_FILE," ""
+
+    # disable sending telemetry (on slow networks this makes the application very slow otherwise)
+    substituteInPlace openbb_terminal/loggers.py \
+      --replace '"""Send log record to Posthog"""' "return"
+  '';
+
+  patches = [ ./0001-check-if-directory-exists.patch ];
+
+  # Download plotly js file, as otherwise python will attempt to write it to a read-only dir
+  plotlyJs = fetchurl {
+    url = "https://cdn.plot.ly/plotly-2.24.2.min.js";
+    hash = "sha256-MdBjrZIx07e6B/WFACQSFtsacDzTAjZpaWAbscM9s2Q=";
+  };
+
+  postPatch = ''
+    mkdir -p openbb_terminal/core/plots/assets
+    cp ${plotlyJs} openbb_terminal/core/plots/assets/plotly-2.24.2.min.js
+  '';
+
+  nativeBuildInputs = with python3Packages; [ poetry-core setuptools ];
+
+  propagatedBuildInputs = with python3Packages; [
+    numpy
+    pandas
+    plotly
+    statsmodels
+    python-i18n
+    python-dotenv
+    posthog
+    rich
+    pydantic
+    aiohttp
+    reportlab
+    svglib
+    pywry
+    pandas-ta
+    beautifulsoup4
+    iso8601
+    yfinance
+    holidays
+    langchain
+    llama_index
+    screeninfo
+    prompt-toolkit
+    python-jose
+    feedparser
+    ccxt
+    pycoingecko
+    financedatabase
+    fundamentalanalysis
+    intrinio_sdk
+    nbformat
+    papermill
+    ipykernel
+    detecta
+    pandas-market-calendars
+  ];
+
+  meta = with lib; {
+    description =
+      "The first financial terminal that is free and fully open source.";
+    homepage = "https://openbb.co/";
+    changelog =
+      "https://github.com/OpenBB-finance/OpenBBTerminal/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
