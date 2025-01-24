From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python anytree
Date: Fri, 24 Jan 2025 05:36:14 +0000
Message-ID: <375763.c2611641057@nixpkgs.nixlore.dev>
In-Reply-To: <375763@nixpkgs.nixlore.dev>
References: <375763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375763#issuecomment-2611641057
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue: <https://github.com/c0fec0de/anytree/issues/270>.

Workaround:

* `python-anytree-poetry-project-name-version.patch`

  ```patch
  diff --git a/pyproject.toml b/pyproject.toml
  index d329ac9..b9fba53 100644
  --- a/pyproject.toml
  +++ b/pyproject.toml
  @@ -1,6 +1,8 @@
  -[tool.poetry]
  +[project]
   name = "anytree"
   version = "2.12.1"
  +
  +[tool.poetry]
   description = "Powerful and Lightweight Python Tree Data Structure with various plugins"
   authors = [
       "c0fec0de <c0fec0de@gmail.com>"
  ```
* overlay

  ```nix
  _final: prev: {
    # TODO wait for https://github.com/c0fec0de/anytree/issues/270
    # TODO wait for https://github.com/NixOS/nixpkgs/issues/375763
    python3Packages = prev.python3Packages.overrideScope (
      _finalPy: prevPy: {
        anytree = prevPy.anytree.overrideAttrs (old: {
          patches = old.patches ++ [ ../patches/python-anytree-poetry-project-name-version.patch ];
        });
      }
    );
  }
  ```
