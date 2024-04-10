From: "Kaniel Kirby" <piratey7007@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goread: init at 1.6.4
Date: Wed, 10 Apr 2024 22:55:04 +0000
Message-ID: <303237.patch.f2df620aaf23@nixpkgs.nixlore.dev>
In-Reply-To: <303237@nixpkgs.nixlore.dev>
References: <303237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303237/commits/f2df620aaf23de2e889b991264b7a52695a30390
X-GitHub-Login: kanielrkirby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 +++++
 pkgs/by-name/go/goread/package.nix | 39 ++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/go/goread/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 26b84016947b..d2a779dc82d7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10191,6 +10191,12 @@
     githubId = 56224949;
     name = "Mia Kanashi";
   };
+  kanielrkirby = {
+    email = "kanielrkirby@runbox.com";
+    github = "kanielrkirby";
+    githubId = 77940607;
+    name = "Kaniel Kirby";
+  };
   karantan = {
     name = "Gasper Vozel";
     email = "karantan@gmail.com";
diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
new file mode 100644
index 000000000000..aa1f5e5f3c74
--- /dev/null
+++ b/pkgs/by-name/go/goread/package.nix
@@ -0,0 +1,39 @@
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
+  doCheck = false;
+  # Tests require network access, not available in Nix builds.
+  # See https://github.com/TypicalAM/goread/issues/45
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
