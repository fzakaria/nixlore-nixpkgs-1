From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fs-uae is not reproducible
Date: Mon, 18 Mar 2024 16:33:05 +0000
Message-ID: <296946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296946
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit
[reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps To Reproduce

#### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A fsuae && nix-build '<nixpkgs>' -A fsuae --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#fsuae && nix build nixpkgs#fsuae --rebuild --keep-failed
```
#### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
#### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A fsuae)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#fsuae)
```
### Additional context

After checking out https://github.com/NixOS/nixpkgs/commit/3da824d0b1fcc874bfb26412139949fb47cc10f4 and building `fsuae`, output of
```sh
diffoscope --fuzzy-threshold 0 /nix/store/p5xdglslfwgkwr5pnf3n4d919ar4x0b8-fs-uae-3.1.66 /nix/store/p5xdglslfwgkwr5pnf3n4d919ar4x0b8-fs-uae-3.1.66.check
```
was:
```
--- /nix/store/p5xdglslfwgkwr5pnf3n4d919ar4x0b8-fs-uae-3.1.66
+++ /nix/store/p5xdglslfwgkwr5pnf3n4d919ar4x0b8-fs-uae-3.1.66.check
│   --- /nix/store/p5xdglslfwgkwr5pnf3n4d919ar4x0b8-fs-uae-3.1.66/share
├── +++ /nix/store/p5xdglslfwgkwr5pnf3n4d919ar4x0b8-fs-uae-3.1.66.check/share
│ │   --- /nix/store/p5xdglslfwgkwr5pnf3n4d919ar4x0b8-fs-uae-3.1.66/share/fs-uae
│ ├── +++ /nix/store/p5xdglslfwgkwr5pnf3n4d919ar4x0b8-fs-uae-3.1.66.check/share/fs-uae
│ │ │   --- /nix/store/p5xdglslfwgkwr5pnf3n4d919ar4x0b8-fs-uae-3.1.66/share/fs-uae/fs-uae.dat
│ │ ├── +++ /nix/store/p5xdglslfwgkwr5pnf3n4d919ar4x0b8-fs-uae-3.1.66.check/share/fs-uae/fs-uae.dat
│ │ │ ├── zipinfo {}
│ │ │ │ @@ -1,9 +1,9 @@
│ │ │ │  Zip file size: 1934188 bytes, number of entries: 1779
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/
│ │ │ │  drwxr-xr-x  3.0 unx        0 b- stor 80-Jan-01 00:00 share/applications/
│ │ │ │  -rw-r--r--  3.0 unx      221 t- defN 80-Jan-01 00:00 share/applications/fs-uae.desktop
│ │ │ │  drwxr-xr-x  3.0 unx        0 b- stor 80-Jan-01 00:00 share/fs-uae/
│ │ │ │  drwxr-xr-x  3.0 unx        0 b- stor 80-Jan-01 00:00 share/fs-uae/2x_1920_1080/
│ │ │ │  -rw-r--r--  3.0 unx      146 t- defN 80-Jan-01 00:00 share/fs-uae/2x_1920_1080/theme.conf
│ │ │ │  drwxr-xr-x  3.0 unx        0 b- stor 80-Jan-01 00:00 share/fs-uae/2x_1920_1080_bezel/
│ │ │ │  -rw-r--r--  3.0 unx    22643 b- defN 80-Jan-01 00:00 share/fs-uae/2x_1920_1080_bezel/overlay.png
│ │ │ │ @@ -1719,63 +1719,63 @@
│ │ │ │  -rw-r--r--  3.0 unx     1479 b- stor 80-Jan-01 00:00 share/icons/hicolor/32x32/apps/fs-uae.png
│ │ │ │  drwxr-xr-x  3.0 unx        0 b- stor 80-Jan-01 00:00 share/icons/hicolor/48x48/
│ │ │ │  drwxr-xr-x  3.0 unx        0 b- stor 80-Jan-01 00:00 share/icons/hicolor/48x48/apps/
│ │ │ │  -rw-r--r--  3.0 unx     2303 b- stor 80-Jan-01 00:00 share/icons/hicolor/48x48/apps/fs-uae.png
│ │ │ │  drwxr-xr-x  3.0 unx        0 b- stor 80-Jan-01 00:00 share/icons/hicolor/64x64/
│ │ │ │  drwxr-xr-x  3.0 unx        0 b- stor 80-Jan-01 00:00 share/icons/hicolor/64x64/apps/
│ │ │ │  -rw-r--r--  3.0 unx     2987 b- stor 80-Jan-01 00:00 share/icons/hicolor/64x64/apps/fs-uae.png
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/cs/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/cs/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4698 b- defN 24-Mar-17 10:12 share/locale/cs/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/da/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/da/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4755 b- defN 24-Mar-17 10:12 share/locale/da/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/de/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/de/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4843 b- defN 24-Mar-17 10:12 share/locale/de/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/eo/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/eo/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4225 b- defN 24-Mar-17 10:12 share/locale/eo/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/es/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/es/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4832 b- defN 24-Mar-17 10:12 share/locale/es/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/fi/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/fi/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4979 b- defN 24-Mar-17 10:12 share/locale/fi/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/fr/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/fr/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4766 b- defN 24-Mar-17 10:12 share/locale/fr/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/hu/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/hu/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx      546 b- defN 24-Mar-17 10:12 share/locale/hu/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/it/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/it/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4867 b- defN 24-Mar-17 10:12 share/locale/it/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/nb/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/nb/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4878 b- defN 24-Mar-17 10:12 share/locale/nb/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/nl/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/nl/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4753 b- defN 24-Mar-17 10:12 share/locale/nl/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/pl/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/pl/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     5057 b- defN 24-Mar-17 10:12 share/locale/pl/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/pt/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/pt/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4840 b- defN 24-Mar-17 10:12 share/locale/pt/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/pt_BR/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/pt_BR/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     5051 b- defN 24-Mar-17 10:12 share/locale/pt_BR/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/sr/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/sr/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     3976 b- defN 24-Mar-17 10:12 share/locale/sr/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/sv/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/sv/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     3640 b- defN 24-Mar-17 10:12 share/locale/sv/LC_MESSAGES/fs-uae.mo
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/tr/
│ │ │ │ -drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-17 10:12 share/locale/tr/LC_MESSAGES/
│ │ │ │ --rw-r--r--  3.0 unx     4727 b- defN 24-Mar-17 10:12 share/locale/tr/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/cs/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/cs/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4698 b- defN 24-Mar-18 16:10 share/locale/cs/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/da/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/da/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4755 b- defN 24-Mar-18 16:10 share/locale/da/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/de/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/de/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4843 b- defN 24-Mar-18 16:10 share/locale/de/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/eo/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/eo/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4225 b- defN 24-Mar-18 16:10 share/locale/eo/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/es/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/es/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4832 b- defN 24-Mar-18 16:10 share/locale/es/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/fi/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/fi/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4979 b- defN 24-Mar-18 16:10 share/locale/fi/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/fr/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/fr/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4766 b- defN 24-Mar-18 16:10 share/locale/fr/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/hu/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/hu/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx      546 b- defN 24-Mar-18 16:10 share/locale/hu/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/it/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/it/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4867 b- defN 24-Mar-18 16:10 share/locale/it/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/nb/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/nb/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4878 b- defN 24-Mar-18 16:10 share/locale/nb/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/nl/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/nl/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4753 b- defN 24-Mar-18 16:10 share/locale/nl/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/pl/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/pl/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     5057 b- defN 24-Mar-18 16:10 share/locale/pl/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/pt/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/pt/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4840 b- defN 24-Mar-18 16:10 share/locale/pt/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/pt_BR/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/pt_BR/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     5051 b- defN 24-Mar-18 16:10 share/locale/pt_BR/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/sr/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/sr/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     3976 b- defN 24-Mar-18 16:10 share/locale/sr/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/sv/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/sv/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     3640 b- defN 24-Mar-18 16:10 share/locale/sv/LC_MESSAGES/fs-uae.mo
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/tr/
│ │ │ │ +drwxr-xr-x  3.0 unx        0 b- stor 24-Mar-18 16:10 share/locale/tr/LC_MESSAGES/
│ │ │ │ +-rw-r--r--  3.0 unx     4727 b- defN 24-Mar-18 16:10 share/locale/tr/LC_MESSAGES/fs-uae.mo
│ │ │ │  drwxr-xr-x  3.0 unx        0 b- stor 80-Jan-01 00:00 share/mime/
│ │ │ │  drwxr-xr-x  3.0 unx        0 b- stor 80-Jan-01 00:00 share/mime/packages/
│ │ │ │  -rw-r--r--  3.0 unx      352 t- defN 80-Jan-01 00:00 share/mime/packages/fs-uae.xml
│ │ │ │  1779 files, 2866276 bytes uncompressed, 1553190 bytes compressed:  45.8%
```
So it seems to just be some timestamps in the archive `/share/fs-uae/fs-uae.dat`.

ᵗʰᶦˢ ᵗᵉᵐᵖˡᵃᵗᵉ ᶦˢ ʷᵉᶦʳᵈ

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296946
