From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Packages.spacy: Broken compilation
Date: Wed, 07 May 2025 09:34:15 +0000
Message-ID: <402089.c2857867265@nixpkgs.nixlore.dev>
In-Reply-To: <402089@nixpkgs.nixlore.dev>
References: <402089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402089#issuecomment-2857867265
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first compilation error I have is:

`spacy/ml/parser_model.pyx:8:0: 'thinc/backends/linalg.pxd' not found`

The `pyproject.toml` of `spaCY==3.8.5` (latest version, present in nixpkgs) currently requires `"thinc>=8.3.4,<8.4.0",`.
https://github.com/explosion/spaCy/blob/master/pyproject.toml

The file `pkgs/development/python-modules/thinc/default.nix` currently packages version `9.1.1`.

Could this be the cause?
