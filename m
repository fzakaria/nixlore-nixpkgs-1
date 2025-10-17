From: "Goorzhel" <Goorzhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gscan2pdf : Build failed (perl5.38.2-gscan2pdf-2.13.3)
Date: Fri, 17 Oct 2025 05:25:15 +0000
Message-ID: <355168.c3413938568@nixpkgs.nixlore.dev>
In-Reply-To: <355168@nixpkgs.nixlore.dev>
References: <355168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355168#issuecomment-3413938568
X-GitHub-Login: Goorzhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test's source should be safe to paste here under GPLv3 (as it's only accessible through [a tarball on Sourceforge](https://sourceforge.net/projects/gscan2pdf/files/gscan2pdf/2.13.4/)):

t/241_threshold.t
```perl
use warnings;
use strict;
use File::Basename;    # Split filename into dir, file, ext
use IPC::System::Simple qw(system capture);
use Test::More tests => 4;

BEGIN {
    use_ok('Gscan2pdf::Document');
    use Gtk3 -init;    # Could just call init separately
}

#########################

Gscan2pdf::Translation::set_domain('gscan2pdf');
use Log::Log4perl qw(:easy);
Log::Log4perl->easy_init($WARN);
my $logger = Log::Log4perl::get_logger;
Gscan2pdf::Document->setup($logger);

# Create test image
system(qw(convert rose: test.jpg));

my $slist = Gscan2pdf::Document->new;

# dir for temporary files
my $dir = File::Temp->newdir;
$slist->set_dir($dir);

$slist->import_files(
    paths             => ['test.jpg'],
    finished_callback => sub {
        $slist->threshold(
            threshold         => 80,
            page              => $slist->{data}[0][2]{uuid},
            finished_callback => sub {
                is( system( 'identify', $slist->{data}[0][2]{filename} ),
                    0, 'created valid file' );
                is( dirname("$slist->{data}[0][2]{filename}"),
                    "$dir", 'using session directory' );
                $slist->save_pdf(
                    path          => 'test.pdf',
                    list_of_pages => [ $slist->{data}[0][2]{uuid} ],
                    options       => {
                        compression => 'none',
                    },
                    finished_callback => sub { Gtk3->main_quit }
                );
            }
        );
    }
);
Gtk3->main;

like(
    capture("pdfinfo test.pdf"),
    qr/Page size:\s+70 x 46 pts/,
    'created valid PDF'
);

#########################

unlink 'test.jpg', <$dir/*>;
rmdir $dir;
Gscan2pdf::Document->quit();
```
All this test is doing is running an 80% threshold on the 70x46 `rose:` image and exporting it to PDF. The failure is the PDF coming out 5040x3312 instead of 70x46.

I suspected a version change in PDFBuilder, but I didn't find one:

inputDrvs
```jq
#!/usr/bin/env -S jq -f
.[].inputDrvs
| keys
| map(gsub(".nix.store.[0-9a-z]+-(?<name>.*).drv"; "\(.name)"))
| sort
```
```diff
% old=$(nix derivation show /nix/store/ci255714fbgk0g7j1bldf1yhp3321qcw-perl5.40.0-gscan2pdf-2.13.4.drv^out)
% new=$(nix derivation show /nix/store/mi6mjsv5x861ki393lsy7skgm7kfaqlf-perl5.40.0-gscan2pdf-2.13.4.drv^out)
% diff -U0 <(./inputDrvs <<< $old) <(./inputDrvs <<< $new)
--- /proc/self/fd/14	2025-10-16 22:18:51.636688702 -0700
+++ /proc/self/fd/16	2025-10-16 22:18:51.636688702 -0700
@@ -2 +2 @@
-  "bash-5.2p37",
+  "bash-5.3p3",
@@ -5 +5 @@
-  "ghostscript-with-X-10.05.1",
+  "ghostscript-with-X-10.06.0",
@@ -7 +7 @@
-  "imagemagick-7.1.2-3",
+  "imagemagick-7.1.2-5",
@@ -9,2 +9,2 @@
-  "librsvg-2.60.0",
-  "libtiff-4.7.0",
+  "librsvg-2.61.1",
+  "libtiff-4.7.1",
@@ -29,2 +29,2 @@
-  "perl5.40.0-Image-Magick-7.1.2-3",
-  "perl5.40.0-Image-PNG-Libpng-0.57",
+  "perl5.40.0-Image-Magick-7.1.2-5",
+  "perl5.40.0-Image-PNG-Libpng-0.59",
@@ -43 +43 @@
-  "sane-backends-1.3.1",
+  "sane-backends-1.4.0",
```
All inputs of the failing derivation, mi6mjsv5x861ki393lsy7skgm7kfaqlf
```
$ nix derivation show /nix/store/mi6mjsv5x861ki393lsy7skgm7kfaqlf-perl5.40.0-gscan2pdf-2.13.4.drv^out | ./inputDrvs
[
  "bash-5.3p3",
  "djvulibre-3.5.29",
  "file-5.45",
  "ghostscript-with-X-10.06.0",
  "gscan2pdf-2.13.4.tar.xz",
  "imagemagick-7.1.2-5",
  "liberation-fonts-2.1.5",
  "librsvg-2.61.1",
  "libtiff-4.7.1",
  "pdftk-3.3.3",
  "perl-5.40.0",
  "perl5.40.0-Cairo-1.109",
  "perl5.40.0-Cairo-GObject-1.005",
  "perl5.40.0-Config-General-2.65",
  "perl5.40.0-Data-UUID-1.226",
  "perl5.40.0-Date-Calc-6.4",
  "perl5.40.0-Filesys-Df-0.92",
  "perl5.40.0-Glib-1.3294",
  "perl5.40.0-Glib-Object-Introspection-0.051",
  "perl5.40.0-GooCanvas2-0.06",
  "perl5.40.0-Graphics-TIFF-20",
  "perl5.40.0-Gtk3-0.038",
  "perl5.40.0-Gtk3-ImageView-10",
  "perl5.40.0-Gtk3-SimpleList-0.21",
  "perl5.40.0-HTML-Parser-3.81",
  "perl5.40.0-IO-String-1.08",
  "perl5.40.0-IPC-System-Simple-1.30",
  "perl5.40.0-Image-Magick-7.1.2-5",
  "perl5.40.0-Image-PNG-Libpng-0.59",
  "perl5.40.0-Image-Sane-5",
  "perl5.40.0-List-MoreUtils-0.430",
  "perl5.40.0-Locale-Codes-3.76",
  "perl5.40.0-Log-Log4perl-1.57",
  "perl5.40.0-PDF-Builder-3.025",
  "perl5.40.0-Proc-ProcessTable-0.636",
  "perl5.40.0-Set-IntSpan-1.19",
  "perl5.40.0-Sub-Override-0.09",
  "perl5.40.0-Test-Pod-1.52",
  "perl5.40.0-Try-Tiny-0.31",
  "perl5.40.0-gettext-1.07",
  "poppler-utils-25.07.0",
  "sane-backends-1.4.0",
  "sane-frontends-1.0.14",
  "stdenv-linux",
  "tesseract-3.05.02",
  "unpaper-7.0.0",
  "wrap-gapps-hook",
  "xvfb-run-1+g87f6705"
]
```
