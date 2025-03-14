From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-svg2pdfconverter: init at 1.3.0
Date: Fri, 14 Mar 2025 18:00:53 +0000
Message-ID: <319013.c2725401244@nixpkgs.nixlore.dev>
In-Reply-To: <319013@nixpkgs.nixlore.dev>
References: <319013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319013#issuecomment-2725401244
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tested this some more, and I would suggest packaging as below.

1.  At least one backend needs to be enabled, otherwise the package is not really useful.
2. `pythonImportsCheck` for activated modules.
3. `postPatch` to correctly provide the path to Inkscape / rsvgconvert.
4. `homepage` not pointing to PyPI

```nix
{
  lib,
  buildPythonPackage,
  setuptools,
  sphinx,
  cairosvg,
  inkscape,
  librsvg,
  fetchPypi,

  withCairosvg ? false,
  withInkscape ? false,
  withLibrsvg ? true,
}:

assert (withCairosvg || withInkscape || withLibrsvg);

buildPythonPackage rec {
  pname = "sphinxcontrib-svg2pdfconverter";
  version = "1.3.0";
  pyproject = true;

  src = fetchPypi {
    inherit version;
    pname = "sphinxcontrib_svg2pdfconverter";
    hash = "sha256-ZBGkzC9X7tlqDXu/oTn2jL55gwGIgeHm18RgU81pkR8=";
  };

  # for enabled modules: provide the full path to the binary
  postPatch =
    lib.optionalString withLibrsvg ''
      substituteInPlace sphinxcontrib/rsvgconverter.py \
        --replace-fail "'rsvg_converter_bin', 'rsvg-convert'" "'rsvg_converter_bin', '${lib.getExe' librsvg "rsvg-convert"}'"
    ''
    + lib.optionalString withInkscape ''
      substituteInPlace sphinxcontrib/inkscapeconverter.py \
        --replace-fail "'inkscape_converter_bin', 'inkscape'" "'inkscape_converter_bin', '${lib.getExe inkscape}'"
    '';

  build-system = [ setuptools ];

  dependencies = [ sphinx ] ++ lib.optional withCairosvg cairosvg;

  doCheck = false; # no tests

  pythonImportsCheck =
    lib.optional withCairosvg "sphinxcontrib.cairosvgconverter"
    ++ lib.optional withInkscape "sphinxcontrib.inkscapeconverter"
    ++ lib.optional withLibrsvg "sphinxcontrib.rsvgconverter";

  pythonNamespaces = [ "sphinxcontrib" ];

  meta = {
    description = "Sphinx SVG to PDF converter extension";
    homepage = "https://github.com/missinglinkelectronics/sphinxcontrib-svg2pdfconverter";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ dansbandit ];
  };
}
```
