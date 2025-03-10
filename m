From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Odoo 17 can't generate PDF for print in Manufacturing
Date: Mon, 10 Mar 2025 17:04:48 +0000
Message-ID: <363387.c2711266946@nixpkgs.nixlore.dev>
In-Reply-To: <363387@nixpkgs.nixlore.dev>
References: <363387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363387#issuecomment-2711266946
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since reportlab v4.X functionality has been split into multiple packages. This change has not been incorporated into the build recipe. The optional packages need wrapping into nixpkgs, and optional-dependencies should be set for the package reportlabs.

In the meantime you can use an overlay to make the package available to your python environment. I'll try to allocate some time this month to PR against nixpkgs with the required changes.

rlPyCairo basically wraps py-cairo and is required to output/print 2d graphics (svg, barcodes).

```nix
let
pythonEnvironment = pkgs.python312.withPackages (ps: [
    ps.rlPyCairo # Required for odoo, not included in upstream requirements (py>=3.12.0)
]);
in {
nixpkgs.overlays = [
    (_final: previous: {
      python312 = previous.python312.override {
        packageOverrides = packagesFinal: packagesPrevious: {
          rlPyCairo = packagesPrevious.buildPythonPackage ({
            pname = "rlPyCairo";
            version = "0.3.0";
            pyproject = true;

            src = previous.fetchhg {
              url = "https://hg.reportlab.com/hg-public/rlPyCairo";
              rev = "3c6cc9281052";
              hash = "sha256-KlGG1Qw/TYkq96cE2cwqftZKozprbbufh4xpWoXLOL8=";
            };

            build-system = [
              packagesPrevious.setuptools
            ];

            dependencies = [
              packagesPrevious.pycairo
              packagesFinal.new-freetype-py
            ];

            meta = {
              description = "Plugin backend renderer for reportlab.graphics.renderPM";
              homepage = "https://www.reportlab.com/";
              license = lib.licenses.bsd3;
            };
          });

          # New name to not cause high amount of downstream rebuilds
          new-freetype-py = packagesPrevious.freetype-py.overrideAttrs (old: {
            pname = "freetype-py";
            version = "2.3.0";
            pyproject = true;

            src = previous.fetchFromGitHub {
              owner = "rougier";
              repo = "freetype-py";
              rev = "v2.3.0";
              hash = "sha256-dZyULhsogicYniXRDaPFAq+tkGiG14SZsjM/raKtNxU=";
            };

            nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ packagesPrevious.setuptools ];
          });
    };
    };
})];
```
