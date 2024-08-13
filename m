From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Tue, 13 Aug 2024 22:10:18 +0000
Message-ID: <323927.c2287226773@nixpkgs.nixlore.dev>
In-Reply-To: <323927@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#issuecomment-2287226773
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's being updated to the latest version then `pypager` is now required too. For local testing I'm using:

```nix
{ lib
, buildPythonPackage
, fetchFromGitHub
, prompt_toolkit
, pygments
, pathspec
, setuptools
}:

buildPythonPackage rec {
  pname = "pypager";
  version = "3.0.1";
  format = "pyproject";

  src = fetchFromGitHub {
    owner = "prompt-toolkit";
    repo = pname;
    rev = "0255d59a14ffba81c3842ef570c96c8dfee91e8e";
    hash = "sha256-uPpVAI12INKFZDiTQdzQ0dhWCBAGeu0488zZDEV22mU=";
  };

  buildInputs = [
    setuptools
  ];

  propagatedBuildInputs = [
    prompt_toolkit
    pygments
  ];

  pythonImportsCheck = [ "pypager" ];

  meta = with lib; {
    description = "Pure Python pager (like \"more\" and \"less\")";
    homepage = "https://github.com/prompt-toolkit/pypager";
    license = licenses.bsd3;
    maintainers = with maintainers; [ ];
  };
}

```
