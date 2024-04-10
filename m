From: "Kaniel Kirby" <piratey7007@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goread: init at 1.6.4
Date: Wed, 10 Apr 2024 17:48:21 +0000
Message-ID: <303166.patch.7cb7455e92cc@nixpkgs.nixlore.dev>
In-Reply-To: <303166@nixpkgs.nixlore.dev>
References: <303166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303166/commits/7cb7455e92cc19d2c687e0caf3dba8270c3164ed
X-GitHub-Login: kanielrkirby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 +++++
 pkgs/by-name/go/goread/package.nix | 38 ++++++++++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/go/goread/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 26b84016947b..825c628dcea5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10098,6 +10098,12 @@
     githubId = 66669;
     name = "Jeff Zellner";
   };
+  kanielrkirby = {
+    email = "kanielrkirby@runbox.com";
+    name = "Kaniel Kirby";
+    github = "kanielrkirby";
+    githubId = 77940607;
+  };
   k3a = {
     email = "git+nix@catmail.app";
     name = "Mario Hros";
diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
new file mode 100644
index 000000000000..ff1eeb146578
--- /dev/null
+++ b/pkgs/by-name/go/goread/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "goread";
+  version = "1.6.4";
+
+  src = fetchFromGitHub {
+    owner = "TypicalAM";
+    repo = "goread";
+    rev = "v${version}";
+    hash = "sha256-m6reRaJNeFhJBUatfPNm66LwTXPdD/gioT8HTv52QOw=";
+  };
+
+  vendorHash = "sha256-/kxEnw8l9S7WNMcPh1x7xqiQ3L61DSn6DCIvJlyrip0=";
+
+  doCheck = false; # See https://github.com/TypicalAM/goread/issues/45
+
+  meta = with lib; {
+    description = "Beautiful program to read your RSS/Atom feeds right in the terminal!";
+    homepage = "https://github.com/TypicalAM/goread";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kanielrkirby ];
+    mainProgram = "goread";
+    descriptionLong = ''
+      goread is an RSS/Atom feed reader for the terminal. It allows you to categorize and follow feeds and read articles right in the commandline! It's accompanied by a beautiful TUI made with bubble tea. Features include:
+      - Categorizing feeds
+      - Downloading articles for later use
+      - Offline mode
+      - Customizable colorschemes
+      - OPML file support
+      - A nice and simple TUI
+    '';
+  };
+}
+
