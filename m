From: "steinuil" <steinuil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-psd-tools
Date: Fri, 29 Mar 2024 12:25:35 +0000
Message-ID: <299535.c2027177769@nixpkgs.nixlore.dev>
In-Reply-To: <299535@nixpkgs.nixlore.dev>
References: <299535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299535#issuecomment-2027177769
X-GitHub-Login: steinuil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding the package to use `cython_3` instead of `cython` seems to do the trick, but it breaks the pytestCheckPhase.

https://gist.github.com/steinuil/b0a0e4ec4cef0663d5214de33edc4ad8#file-override-txt

I put this in my overlay:

```nix
final: prev: {
  pythonPackagesExtensions =
    prev.pythonPackagesExtensions ++ [
      (pyFinal: pyPrev: {
        psd-tools = pyPrev.psd-tools.overridePythonAttrs (o: {
          dontUsePytestCheck = true;
          nativeBuildInputs = [
            pyPrev.pythonPackages.cython_3
          ];
        });
      })
    ];
}
```
