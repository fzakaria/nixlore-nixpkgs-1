From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioccheck: drop
Date: Sun, 06 Jul 2025 14:45:12 +0000
Message-ID: <422952.patch.cdc045899e83@nixpkgs.nixlore.dev>
In-Reply-To: <422952@nixpkgs.nixlore.dev>
References: <422952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422952/commits/cdc045899e83699d370e014aff19279e64b8b8be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained since 2023
---
 pkgs/by-name/io/ioccheck/package.nix | 106 ---------------------------
 pkgs/top-level/aliases.nix           |   1 +
 2 files changed, 1 insertion(+), 106 deletions(-)
 delete mode 100644 pkgs/by-name/io/ioccheck/package.nix

diff --git a/pkgs/by-name/io/ioccheck/package.nix b/pkgs/by-name/io/ioccheck/package.nix
deleted file mode 100644
index 1cc7b79667ce..000000000000
--- a/pkgs/by-name/io/ioccheck/package.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-let
-  py = python3.override {
-    self = py;
-    packageOverrides = self: super: {
-      emoji = super.emoji.overridePythonAttrs rec {
-        version = "1.7.0";
-
-        src = fetchFromGitHub {
-          owner = "carpedm20";
-          repo = "emoji";
-          rev = "v${version}";
-          hash = "sha256-vKQ51RP7uy57vP3dOnHZRSp/Wz+YDzeLUR8JnIELE/I=";
-        };
-      };
-
-      # Support for later tweepy releases is missing
-      # https://github.com/ranguli/ioccheck/issues/70
-      tweepy = super.tweepy.overridePythonAttrs rec {
-        version = "3.10.0";
-
-        src = fetchFromGitHub {
-          owner = "tweepy";
-          repo = "tweepy";
-          rev = "v${version}";
-          hash = "sha256-3BbQeCaAhlz9h5GnhficNubJHu4kTpnCDM4oKzlti0w=";
-        };
-        doCheck = false;
-        dependencies =
-          with self;
-          [
-            requests
-            requests-oauthlib
-            six
-          ]
-          ++ requests.optional-dependencies.socks;
-      };
-    };
-  };
-in
-py.pkgs.buildPythonApplication {
-  pname = "ioccheck";
-  version = "unstable-2021-09-29";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ranguli";
-    repo = "ioccheck";
-    rev = "db02d921e2519b77523a200ca2d78417802463db";
-    hash = "sha256-qf5tHIpbj/BfrzUST+EzohKh1hUg09KwF+vT0tj1+FE=";
-  };
-
-  nativeBuildInputs = with py.pkgs; [
-    poetry-core
-  ];
-
-  pythonRelaxDeps = [
-    "backoff"
-    "pyfiglet"
-    "tabulate"
-    "termcolor"
-    "vt-py"
-  ];
-
-  propagatedBuildInputs = with py.pkgs; [
-    backoff
-    click
-    emoji
-    jinja2
-    pyfiglet
-    ratelimit
-    requests
-    shodan
-    tabulate
-    termcolor
-    tweepy
-    vt-py
-  ];
-
-  nativeCheckInputs = with py.pkgs; [
-    pytestCheckHook
-  ];
-
-  postPatch = ''
-    # Can be removed with the next release
-    substituteInPlace pyproject.toml \
-      --replace '"hurry.filesize" = "^0.9"' ""
-  '';
-
-  pythonImportsCheck = [
-    "ioccheck"
-  ];
-
-  meta = with lib; {
-    description = "Tool for researching IOCs";
-    mainProgram = "ioccheck";
-    homepage = "https://github.com/ranguli/ioccheck";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c69ff6e49ecf..c1f29ec3bfb5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -929,6 +929,7 @@ mapAliases {
   inotifyTools = inotify-tools;
   insync-emblem-icons = throw "'insync-emblem-icons' has been removed, use 'insync-nautilus' instead"; # Added 2025-05-14
   inter-ui = throw "'inter-ui' has been renamed to/replaced by 'inter'"; # Converted to throw 2024-10-17
+  ioccheck = throw "ioccheck was dropped since it was unmaintained."; # Added 2025-07-06
   ipfs = kubo; # Added 2022-09-27
   ipfs-migrator-all-fs-repo-migrations = kubo-fs-repo-migrations; # Added 2022-09-27
   ipfs-migrator-unwrapped = kubo-migrator-unwrapped; # Added 2022-09-27
