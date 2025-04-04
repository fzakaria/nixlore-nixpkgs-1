From: "tmarkov" <tmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.rapidocr-onnxruntime with CUDA
Date: Fri, 04 Apr 2025 12:38:50 +0000
Message-ID: <388681.c2778618490@nixpkgs.nixlore.dev>
In-Reply-To: <388681@nixpkgs.nixlore.dev>
References: <388681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388681#issuecomment-2778618490
X-GitHub-Login: tmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this remains broken, I use the following overlay to workaround. It effectively just reverts the problematic commit (of course, this will reintroduce the issue that commit fixes, but at least everything builds).

```nix
  nixpkgs.overlays = [
    (final: prev: {
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [(
        python-final: python-prev: {
          onnxruntime = python-prev.onnxruntime.overridePythonAttrs (
            oldAttrs: {
              buildInputs = lib.lists.remove pkgs.onnxruntime oldAttrs.buildInputs;
            }
          );
        }
      )];
    })
  ];
```
