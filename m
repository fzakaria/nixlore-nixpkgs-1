From: "computerscience-person" <computerscience-person@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: pythonPackages.category-encoders
Date: Wed, 24 Apr 2024 04:34:18 +0000
Message-ID: <306451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306451
X-GitHub-Login: computerscience-person
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

**Metadata**

* homepage URL: https://contrib.scikit-learn.org/category_encoders/
* source URL: https://github.com/scikit-learn-contrib/category_encoders
* license: bsd
* platforms: unix, linux, darwin, ...

Would be nice for this to be packaged as its relatively straightforward. Below is a snippet from my flake packaging category-encoders. Haven't tested if it 100% works, but I hope it gives a good starting point for a maintainer.
```nix
{
  category-encoders = let
        pname = "category-encoders";
        version = "2.6.3";
      in pkgs.python3Packages.buildPythonPackage {
        inherit pname version;
        src = pkgs.fetchurl {
          # inherit pname version;
          url = "https://files.pythonhosted.org/packages/3f/21/79a3fdf7998035ddd601ed4df6ac8b1e273ec61b30c05cf18df0042e308f/category_encoders-2.6.3.tar.gz";
          sha256 = "d9f14705ed4b536eaf9cfc81b76d67a50b2f16f8f3eda498c57d7da19655530c";
        };
        buildInputs = with pkgs.python3Packages; [
          numpy
          scikit-learn
          scipy
          statsmodels
          pandas
          patsy
        ];
}
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306451
