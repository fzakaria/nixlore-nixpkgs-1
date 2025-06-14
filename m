From: "Libadoxon" <Libadoxon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.rapidocr-onnxruntime with CUDA
Date: Sat, 14 Jun 2025 15:35:28 +0000
Message-ID: <388681.c2972836368@nixpkgs.nixlore.dev>
In-Reply-To: <388681@nixpkgs.nixlore.dev>
References: <388681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388681#issuecomment-2972836368
X-GitHub-Login: Libadoxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use following overlay as a workaround, adapted from https://github.com/NixOS/nixpkgs/pull/408208:
```nix
(final: prev: {
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
      (python-final: python-prev: {
        rapidocr-onnxruntime = python-prev.rapidocr-onnxruntime.overridePythonAttrs (oldAttrs: rec {
          version = "2.1.0";
          src = prev.fetchFromGitHub {
            owner = "RapidAI";
            repo = "RapidOCR";
            tag = "v${version}";
            hash = "sha256-4R2rOCfnhElII0+a5hnvbn+kKQLEtH1jBvfFdxpLEBk=";
          };

          doCheck = false;
        });
      })
    ];
  })
```
