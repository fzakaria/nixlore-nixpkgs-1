From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/37] perlPackages.MusicBrainzDiscID: add compat patch
Date: Sat, 19 Oct 2024 11:19:28 +0000
Message-ID: <349743.patch.53587736fd31@nixpkgs.nixlore.dev>
In-Reply-To: <349743@nixpkgs.nixlore.dev>
References: <349743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349743/commits/53587736fd31d179c108abd3368ce406cf0ffe5f
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...inz-DiscID---ExtUtils-ParseXS-compat.patch | 19 +++++++++++++++++++
 pkgs/top-level/perl-packages.nix              |  3 +++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/perl-modules/MusicBrainz-DiscID---ExtUtils-ParseXS-compat.patch

diff --git a/pkgs/development/perl-modules/MusicBrainz-DiscID---ExtUtils-ParseXS-compat.patch b/pkgs/development/perl-modules/MusicBrainz-DiscID---ExtUtils-ParseXS-compat.patch
new file mode 100644
index 000000000000..f558f7c4dada
--- /dev/null
+++ b/pkgs/development/perl-modules/MusicBrainz-DiscID---ExtUtils-ParseXS-compat.patch
@@ -0,0 +1,19 @@
+Patch from Fedora to fix ExtUtils::ParseXS ≥ 3.57:
+
+  Unparseable XSUB parameter: 'offsets ...' in DiscID.xs, line 116
+
+https://bugzilla-attachments.redhat.com/attachment.cgi?id=2089957
+https://bugzilla.redhat.com/show_bug.cgi?id=2364631
+
+diff -up MusicBrainz-DiscID-0.06/DiscID.xs.orig MusicBrainz-DiscID-0.06/DiscID.xs
+--- MusicBrainz-DiscID-0.06/DiscID.xs.orig	2025-05-15 14:01:31.501503137 +0200
++++ MusicBrainz-DiscID-0.06/DiscID.xs	2025-05-15 14:02:10.538285963 +0200
+@@ -113,7 +113,7 @@ discid_get_track_length( disc, track_num
+ ## Provides the TOC of a known CD.
+ ##
+ int
+-discid_put( disc, first_track, sectors, offsets ... )
++discid_put( disc, first_track, sectors, offsets, ... )
+   DiscId *disc
+   int first_track
+   int sectors
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0ecb24d994f7..4719b6e58252 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24644,6 +24644,9 @@ with self;
       substituteInPlace Makefile.PL \
         --replace-fail '`which pkg-config`' "'$PKG_CONFIG'"
     '';
+    patches = [
+      ../development/perl-modules/MusicBrainz-DiscID---ExtUtils-ParseXS-compat.patch
+    ];
     doCheck = false; # The main test performs network access
     nativeBuildInputs = [ pkgs.pkg-config ];
     propagatedBuildInputs = [ pkgs.libdiscid ];
