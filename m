From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: reportbug
Date: Fri, 05 Jul 2024 07:18:11 +0000
Message-ID: <324605.c2210332573@nixpkgs.nixlore.dev>
In-Reply-To: <324605@nixpkgs.nixlore.dev>
References: <324605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324605#issuecomment-2210332573
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro  Here is the derivation so far. The problem is that the program `reportbug` expects some apt configuration files installed globally (in `/etc` for example). Feel free to tinker with it.
![image](https://github.com/NixOS/nixpkgs/assets/88513682/8467b802-ba03-4a47-a744-1b3ed2029dcd)

```nix
{ lib
, python3
, fetchFromGitLab

, xdg-utils
}:

python3.pkgs.buildPythonApplication rec {
  pname = "reportbug";
  version = "13.0.1";
  pyproject = true;

  src = fetchFromGitLab {
    domain = "salsa.debian.org";
    owner = "reportbug-team";
    repo = "reportbug";
    rev = version;
    hash = "sha256-DBhfajuqtW2Ye+D/WUtf0Woy+IV+vh2QTBS2BwZVUGM=";
  };

  build-system = with python3.pkgs;[
    setuptools
    wheel
  ];

  nativeCheckInpouts = with python3.pkgs;[
    pytestCheckHook
  ];

  buildInputs = [
    xdg-utils
    # apt
  ];

  dependencies = with python3.pkgs; [
    requests
    python-apt
  ];

  pythonImportsCheck = [ "reportbug" ];

  meta = with lib; {
    description = "Reporting bug tool for Debian";
    homepage = "https://salsa.debian.org/reportbug-team/reportbug/-/archive/13.0.1/reportbug-13.0.1.zip";
    license = licenses.mit; # Mentioned  in the setup.py file
    maintainers = with maintainers; [ ByteSudoer ];
    platforms = lib.platforms.unix;
    mainProgram = "reportbug";
  };
}
```
