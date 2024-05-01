From: "Jules Aguillon" <juloo.dsi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] notmuch: install the vim plugin
Date: Wed, 01 May 2024 19:33:13 +0000
Message-ID: <308348.patch.39b74baeb3ee@nixpkgs.nixlore.dev>
In-Reply-To: <308348@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348/commits/39b74baeb3ee893b887d3d866bb423b89845e992
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the vim plugin to $out/share/vim-plugins/notmuch and
$out/share/nvim/site/plugin/notmuch.vim. It is only static files and
doesn't add any dependency so it is enabled by default. Add `withVim`
argument to override this.

Co-authored-by: Jules Aguillon <juloo.dsi@gmail.com>
---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index ba2f75669847..ed1cf3b622ee 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -12,6 +12,7 @@
 , withEmacs ? true
 , withRuby ? true
 , withSfsexp ? true # also installs notmuch-git, which requires sexp-support
+, withVim ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -133,6 +134,10 @@ stdenv.mkDerivation rec {
   + lib.optionalString withSfsexp ''
     cp notmuch-git $out/bin/notmuch-git
     wrapProgram $out/bin/notmuch-git --prefix PATH : $out/bin:${lib.getBin git}/bin
+  '' + lib.optionalString withVim ''
+    make -C vim DESTDIR="$out/share/vim-plugins/notmuch" prefix="" install
+    mkdir -p $out/share/nvim
+    ln -s $out/share/vim-plugins/notmuch $out/share/nvim/site
   '';
 
   passthru = {
