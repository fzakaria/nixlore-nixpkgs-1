From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp3-with-plugins: no plugins actually installed
Date: Mon, 28 Apr 2025 20:36:55 +0000
Message-ID: <402624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402624
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Despite the comment in the [relevant package sources](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/graphics/gimp/plugins/default.nix), no plugins are installed for GIMP3 if installed via gimp3-with-plugins.

### Steps to reproduce

Add pkgs.gimp3-with-plugins to environment.systemPackages, rebuild the system, launch GIMP 3; observe Help -> Plug-In Browser

### Expected behaviour

Plugins such as BIMP or resynthesizer are present in the plugin browser and operable in the editor menus

### Screenshots

![empty GIMP 3 plugins browser](https://github.com/user-attachments/assets/3761f2d8-d703-4922-b186-a820d51dfcbc)

### Relevant log output

```console
$ gimp --version
GNU Image Manipulation Program version 3.0.2
$ find /nix/store -name "*gimp-with-plugins*"
/nix/store/6ry82idvb08q733bm3zzx059d17rh12a-gimp-with-plugins-3.0.2_fish-completions.drv
/nix/store/9f698m9b1mdyk795dp11p29w5m54npgl-gimp-with-plugins-3.0.2_fish-completions.drv
/nix/store/z94ns0fc3lvp7b8yq929fi7h8bykp61p-gimp-with-plugins-3.0.2.drv
/nix/store/7iwkj0fczyklnqfhqc67x788g9qjir6g-gimp-with-plugins-3.0.2_fish-completions
/nix/store/y7f85wxlls3l55kr9f3l1dj76g651pww-gimp-with-plugins-3.0.2
$ ls /nix/store/y7f85wxlls3l55kr9f3l1dj76g651pww-gimp-with-plugins-3.0.2/lib/gimp/3.0/plug-ins/ --format single-column
align-layers
animation-optimize
animation-play
blinds
border-average
busy-dialog
checkerboard
cml-explorer
colormap-remap
colorxhtml
compose
contrast-retinex
crop-zealous
curve-bend
decompose
depth-merge
despeckle
destripe
file-aa
file-bmp
file-cel
file-compressor
file-csource
file-darktable
file-dds
file-desktop-link
file-dicom
file-exr
file-farbfeld
file-faxg3
file-fits
file-fli
file-gbr
file-gegl
file-gif-export
file-gif-load
file-gih
file-glob
file-header
file-heif
file-html-table
file-icns
file-ico
file-iff
file-jp2-load
file-jpeg
file-jpegxl
file-mng
file-openraster
file-pat
file-pcx
file-pdf-export
file-pdf-load
file-pix
file-png
file-pnm
file-ps
file-psd
file-psp
file-raw-data
file-raw-placeholder
file-rawtherapee
file-sgi
file-sunras
file-svg
file-tga
file-tiff
file-wbmp
file-webp
file-wmf
file-xbm
file-xmc
file-xpm
file-xwd
film
flame
foggify
fractal-explorer
gfig
gimpressionist
gmic_gimp_qt
gradient-flare
gradient-map
gradients-save-as-css
grid
guillotine
help
histogram-export
hot
ifs-compose
imagemap
jigsaw
lighting
mail
map-object
metadata-editor
metadata-viewer
nl-filter
pagecurl
palette-offset
palette-sort
palette-to-gradient
plugin-browser
print
procedure-browser
python-console
python-eval
qbist
sample-colorize
screenshot
script-fu
script-fu-server
selection-to-path
smooth-palette
sparkle
sphere-designer
spyro-plus
test-sphere-v3
tile
tile-small
unit-editor
van-gogh-lic
warp
wavelet-decompose
web-browser
$ ls /run/current-system/sw/lib/gimp/3.0/plug-ins/ --format single-column 
align-layers
animation-optimize
animation-play
blinds
border-average
busy-dialog
checkerboard
cml-explorer
colormap-remap
colorxhtml
compose
contrast-retinex
crop-zealous
curve-bend
decompose
depth-merge
despeckle
destripe
file-aa
file-bmp
file-cel
file-compressor
file-csource
file-darktable
file-dds
file-desktop-link
file-dicom
file-exr
file-farbfeld
file-faxg3
file-fits
file-fli
file-gbr
file-gegl
file-gif-export
file-gif-load
file-gih
file-glob
file-header
file-heif
file-html-table
file-icns
file-ico
file-iff
file-jp2-load
file-jpeg
file-jpegxl
file-mng
file-openraster
file-pat
file-pcx
file-pdf-export
file-pdf-load
file-pix
file-png
file-pnm
file-ps
file-psd
file-psp
file-raw-data
file-raw-placeholder
file-rawtherapee
file-sgi
file-sunras
file-svg
file-tga
file-tiff
file-wbmp
file-webp
file-wmf
file-xbm
file-xmc
file-xpm
file-xwd
film
flame
foggify
fractal-explorer
gfig
gimpressionist
gmic_gimp_qt
gradient-flare
gradient-map
gradients-save-as-css
grid
guillotine
help
histogram-export
hot
ifs-compose
imagemap
jigsaw
lighting
mail
map-object
metadata-editor
metadata-viewer
nl-filter
pagecurl
palette-offset
palette-sort
palette-to-gradient
plugin-browser
print
procedure-browser
python-console
python-eval
qbist
sample-colorize
screenshot
script-fu
script-fu-server
selection-to-path
smooth-palette
sparkle
sphere-designer
spyro-plus
test-sphere-v3
tile
tile-small
unit-editor
van-gogh-lic
warp
wavelet-decompose
web-browser
```

### Additional context

No additional context known so far.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05.20250424.f771eb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/707m8gfbdyxhg1sgkiw5x9zh84ya012r-source`

### Notify maintainers

@jtojnar 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402624
