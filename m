From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] flexget: migrate to by-name
Date: Thu, 23 May 2024 12:48:29 +0000
Message-ID: <313977.patch.9d0712a7b350@nixpkgs.nixlore.dev>
In-Reply-To: <313977@nixpkgs.nixlore.dev>
References: <313977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313977/commits/9d0712a7b35004493452ca95a4e5581c4a2bfc9e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/flexget/default.nix            | 114 ------------------
 pkgs/by-name/fl/flexget/package.nix           | 114 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 114 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/applications/networking/flexget/default.nix
 create mode 100644 pkgs/by-name/fl/flexget/package.nix

diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
deleted file mode 100644
index 26ea275144a7..000000000000
--- a/pkgs/applications/networking/flexget/default.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{ lib
-, python3
-, python311
-, fetchFromGitHub
-}:
-
-let
-  python = if (builtins.tryEval python3.pkgs.nose.outPath).success
-    then python3
-    else python311;
-in
-
-python.pkgs.buildPythonApplication rec {
-  pname = "flexget";
-  version = "3.11.41";
-  pyproject = true;
-
-  # Fetch from GitHub in order to use `requirements.in`
-  src = fetchFromGitHub {
-    owner = "Flexget";
-    repo = "Flexget";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-ZSqkD53fdDnKulVPgM9NWXVFXDR0sZ94mRyV1iKS87o=";
-  };
-
-  postPatch = ''
-    # remove dependency constraints but keep environment constraints
-    sed 's/[~<>=][^;]*//' -i requirements.txt
-  '';
-
-  build-system = with python.pkgs; [
-    setuptools
-    wheel
-  ];
-
-  dependencies = with python.pkgs; [
-    # See https://github.com/Flexget/Flexget/blob/master/pyproject.toml
-    apscheduler
-    beautifulsoup4
-    colorama
-    feedparser
-    guessit
-    html5lib
-    jinja2
-    jsonschema
-    loguru
-    psutil
-    pynzb
-    pyrss2gen
-    python-dateutil
-    pyyaml
-    rebulk
-    requests
-    rich
-    rpyc
-    sqlalchemy
-
-    # WebUI requirements
-    cherrypy
-    flask-compress
-    flask-cors
-    flask-login
-    flask-restx
-    flask
-    packaging
-    pyparsing
-    werkzeug
-    zxcvbn
-    pendulum
-
-    # Plugins requirements
-    transmission-rpc
-    qbittorrent-api
-    deluge-client
-    cloudscraper
-    python-telegram-bot
-  ];
-
-  pythonImportsCheck = [
-    "flexget"
-    "flexget.api.core.authentication"
-    "flexget.api.core.database"
-    "flexget.api.core.plugins"
-    "flexget.api.core.schema"
-    "flexget.api.core.server"
-    "flexget.api.core.tasks"
-    "flexget.api.core.user"
-    "flexget.components.thetvdb.api"
-    "flexget.components.tmdb.api"
-    "flexget.components.trakt.api"
-    "flexget.components.tvmaze.api"
-    "flexget.plugins.clients.aria2"
-    "flexget.plugins.clients.deluge"
-    "flexget.plugins.clients.nzbget"
-    "flexget.plugins.clients.pyload"
-    "flexget.plugins.clients.qbittorrent"
-    "flexget.plugins.clients.rtorrent"
-    "flexget.plugins.clients.transmission"
-    "flexget.plugins.services.kodi_library"
-    "flexget.plugins.services.myepisodes"
-    "flexget.plugins.services.pogcal_acquired"
-  ];
-
-  # ~400 failures
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://flexget.com/";
-    changelog = "https://github.com/Flexget/Flexget/releases/tag/v${version}";
-    description = "Multipurpose automation tool for all of your media";
-    license = licenses.mit;
-    maintainers = with maintainers; [ pbsds ];
-  };
-}
diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
new file mode 100644
index 000000000000..26ea275144a7
--- /dev/null
+++ b/pkgs/by-name/fl/flexget/package.nix
@@ -0,0 +1,114 @@
+{ lib
+, python3
+, python311
+, fetchFromGitHub
+}:
+
+let
+  python = if (builtins.tryEval python3.pkgs.nose.outPath).success
+    then python3
+    else python311;
+in
+
+python.pkgs.buildPythonApplication rec {
+  pname = "flexget";
+  version = "3.11.41";
+  pyproject = true;
+
+  # Fetch from GitHub in order to use `requirements.in`
+  src = fetchFromGitHub {
+    owner = "Flexget";
+    repo = "Flexget";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ZSqkD53fdDnKulVPgM9NWXVFXDR0sZ94mRyV1iKS87o=";
+  };
+
+  postPatch = ''
+    # remove dependency constraints but keep environment constraints
+    sed 's/[~<>=][^;]*//' -i requirements.txt
+  '';
+
+  build-system = with python.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python.pkgs; [
+    # See https://github.com/Flexget/Flexget/blob/master/pyproject.toml
+    apscheduler
+    beautifulsoup4
+    colorama
+    feedparser
+    guessit
+    html5lib
+    jinja2
+    jsonschema
+    loguru
+    psutil
+    pynzb
+    pyrss2gen
+    python-dateutil
+    pyyaml
+    rebulk
+    requests
+    rich
+    rpyc
+    sqlalchemy
+
+    # WebUI requirements
+    cherrypy
+    flask-compress
+    flask-cors
+    flask-login
+    flask-restx
+    flask
+    packaging
+    pyparsing
+    werkzeug
+    zxcvbn
+    pendulum
+
+    # Plugins requirements
+    transmission-rpc
+    qbittorrent-api
+    deluge-client
+    cloudscraper
+    python-telegram-bot
+  ];
+
+  pythonImportsCheck = [
+    "flexget"
+    "flexget.api.core.authentication"
+    "flexget.api.core.database"
+    "flexget.api.core.plugins"
+    "flexget.api.core.schema"
+    "flexget.api.core.server"
+    "flexget.api.core.tasks"
+    "flexget.api.core.user"
+    "flexget.components.thetvdb.api"
+    "flexget.components.tmdb.api"
+    "flexget.components.trakt.api"
+    "flexget.components.tvmaze.api"
+    "flexget.plugins.clients.aria2"
+    "flexget.plugins.clients.deluge"
+    "flexget.plugins.clients.nzbget"
+    "flexget.plugins.clients.pyload"
+    "flexget.plugins.clients.qbittorrent"
+    "flexget.plugins.clients.rtorrent"
+    "flexget.plugins.clients.transmission"
+    "flexget.plugins.services.kodi_library"
+    "flexget.plugins.services.myepisodes"
+    "flexget.plugins.services.pogcal_acquired"
+  ];
+
+  # ~400 failures
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://flexget.com/";
+    changelog = "https://github.com/Flexget/Flexget/releases/tag/v${version}";
+    description = "Multipurpose automation tool for all of your media";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6876296c4f9..0d2695e0d2bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30306,8 +30306,6 @@ with pkgs;
 
   flamp = callPackage ../applications/radio/flamp { };
 
-  flexget = callPackage ../applications/networking/flexget { };
-
   fldigi = callPackage ../applications/radio/fldigi {
     hamlib = hamlib_4;
   };
