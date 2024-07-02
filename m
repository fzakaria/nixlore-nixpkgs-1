From: "ethanniser" <ethanniser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: DSPy (language model framework)
Date: Tue, 02 Jul 2024 02:11:49 +0000
Message-ID: <323924.c2201679952@nixpkgs.nixlore.dev>
In-Reply-To: <323924@nixpkgs.nixlore.dev>
References: <323924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323924#issuecomment-2201679952
X-GitHub-Login: ethanniser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
        dspy = with pkgs.python312.pkgs;
          buildPythonPackage rec {
            pname = "dspy-ai";
            version = "2.4.10";
            format = "setuptools";

            src = pkgs.fetchFromGitHub {
              owner = "stanfordnlp";
              repo = "dspy";
              rev = "refs/tags/v${version}";
              hash = "sha256-jfPg1W9Qp0DlAbMXaFqZ6Ri2zMOW6EKUHwi7Azn/yl0=";
            };

            build-system = [setuptools];

            meta = with lib; {
              description = "The framework for programming—not prompting—foundation models";
              downloadPage = "https://github.com/stanfordnlp/dspy";
              homepage = "https://dspy-docs.vercel.app/";
              license = with licenses; [mit];
            };
          };
```

as far as I got
nix loads it but dspy isnt available in python
