From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: colcon-common-extensions
Date: Thu, 31 Oct 2024 17:58:22 +0000
Message-ID: <352674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352674
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Meta package aggregating colcon-core and common extensions

**Metadata**

* homepage URL: http://colcon.readthedocs.io/
* source URL: https://github.com/colcon/colcon-common-extensions
* license: Apache-2.0 license
* platforms: linux,windows,mac
I would like to submit this default.nix:
```nix
{ lib
, buildPythonPackage
, fetchFromGitHub
}:

buildPythonPackage rec {
  pname = "colcon-common-extensions";
  version = "0.3.0";

  src = fetchFromGitHub {
    owner = "colcon";
    repo = "colcon-common-extensions";
    rev = version;
    sha256 = "WgE+33zJb44O7wv1+7vgRnR+Mq7UKn7FFDS6MP8sAjQ=";
  };
  build-system = [ setuptools ];
  # Python 3.12 compatibility
  pythonImportsCheck = [ "colcon_common_extensions" ];
  
  doCheck = true;

  meta = with lib; {
    description = "Common extensions for the colcon build tool";
    homepage = "https://github.com/colcon/colcon-common-extensions";
    license = licenses.asl20;
    maintainers = [ ];
    # Add Python 3.12 support
    pythonSupports = python: python.pythonAtLeast "3.6" && python.pythonOlder "3.13";
  };
}
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352674
