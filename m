From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Sun, 09 Jun 2024 00:07:23 +0000
Message-ID: <278982.c2156234188@nixpkgs.nixlore.dev>
In-Reply-To: <278982@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#issuecomment-2156234188
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case we need these later...
```
{ lib
, buildPythonPackage
, fetchFromGitHub
, isPy27
, setuptools
}:

buildPythonPackage rec {
  pname = "readthedocs-sphinx-search";
  version = "0.3.2";
  pyproject = true;

  disabled = isPy27;

  src = fetchFromGitHub {
    owner = "readthedocs";
    repo = "readthedocs-sphinx-search";
    rev = version;
    hash = "sha256-eFUd6oP258xJQyITWGFI/EGS2d7YJpUICVeZkgUYHXU=";
  };

  nativeBuildInputs = [
    setuptools
  ];

  meta = {
    description = "Enable search-as-you-type feature for docs hosted by RTD.";
    homepage = "https://github.com/readthedocs/readthedocs-sphinx-search";
    changelog = "https://github.com/readthedocs/readthedocs-sphinx-search/releases/tag/${src.rev}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ felbinger ];
  };
}
```
```
{ lib
, buildPythonPackage
, fetchFromGitHub
, isPy27
, setuptools
}:

buildPythonPackage rec {
  pname = "bumpversion";
  version = "0.5.0";
  pyproject = true;

  disabled = isPy27;

  src = fetchFromGitHub {
    owner = "peritus";
    repo = "bumpversion";
    rev = "v${version}";
    hash = "sha256-Ra3ZhsZhg5GLvIK7W3oqD1xOJkV+k9mLGzV0gJnoPw8=";
  };

  nativeBuildInputs = [
    setuptools
  ];

  meta = {
    description = "Version-bump your software with a single command";
    homepage = "https://github.com/peritus/bumpversion";
    changelog = "https://github.com/peritus/bumpversion/releases/tag/${src.rev}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ felbinger ];
  };
}
```
