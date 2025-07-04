From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `lada`
Date: Fri, 04 Jul 2025 04:21:26 +0000
Message-ID: <365074.c3034416732@nixpkgs.nixlore.dev>
In-Reply-To: <365074@nixpkgs.nixlore.dev>
References: <365074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365074#issuecomment-3034416732
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently working on it and trying to get it to build.  This is what I have:

```nix
{
  lib,
  python3,
  python3Packages,
  fetchFromGitHub,
}:

python3.pkgs.buildPythonApplication rec {
  pname = "lada";
  version = "0.7.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ladaapp";
    repo = "lada";
    rev = "v${version}";
    hash = "sha256-NoWQ4or7+7vywhbuWsxXep3jieVQdZMJixVMUOMkxo4=";
  };

  buildInputs = with python3Packages; [
    torch
    (ultralytics.overrideAttrs (old: {
      version = "8.3.157";
      src = fetchPypi {
        pname = "ultralytics";
        version = "8.3.157";
        hash = "sha256-Cvgx561an04Fzxia0MaIs755uS4uRcVyyE4ecv7BYPA=";
      };
    }))
    opencv-python
    tqdm
    (av.overrideAttrs (old: {
      version = "13.1.0";
      src = fetchPypi {
        pname = "av";
        version = "13.1.0";
        hash = "sha256-09pzbFWEfYWW64wmxg4DbxkwAds7xcENqGZWItkGwX4=";
      };
    }))
  ];

  build-system = with python3.pkgs; [
    setuptools
    wheel
  ];

  pythonImportsCheck = [
    "lada"
  ];

  meta = {
    description = "Restore videos with pixelated/mosaic regions";
    homepage = "https://github.com/ladaapp/lada";
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ yiyu ];
    mainProgram = "lada";
  };
}
```

Looks like some tests used by `ultralytics` are failing for some reason.  Maybe if we wait until the official release, they will pin the latest version.  In the meanwhile, I would suggest using [nix-flatpak](https://github.com/gmodena/nix-flatpak') to install it, since it's already packaged on [Flathub](https://flathub.org/apps/io.github.ladaapp.lada).
