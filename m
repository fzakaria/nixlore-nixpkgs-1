From: "sid115" <sid115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ivre
Date: Thu, 30 Jan 2025 22:27:54 +0000
Message-ID: <375245.c2625728668@nixpkgs.nixlore.dev>
In-Reply-To: <375245@nixpkgs.nixlore.dev>
References: <375245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375245#issuecomment-2625728668
X-GitHub-Login: sid115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a derivation with the help of [nix-init](https://github.com/nix-community/nix-init):

```nix
{
  lib,
  python3,
  fetchFromGitHub,
}:

python3.pkgs.buildPythonApplication rec {
  pname = "ivre";
  version = "0.9.21";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ivre";
    repo = "ivre";
    rev = "v${version}";
    hash = "sha256-nskQDjnC2X6qppsTNUHm+FUU55YDngLDhPX++7oMGb0=";
  };

  build-system = [
    python3.pkgs.setuptools
    python3.pkgs.wheel
  ];

  dependencies = with python3.pkgs; [
    bottle
    cryptography
    pymongo
    pyopenssl
  ];

  pythonImportsCheck = [
    "ivre"
  ];

  meta = {
    description = "Network recon framework. Build your own, self-hosted and fully-controlled alternatives to Shodan / ZoomEye / Censys and GreyNoise, run your Passive DNS service, build your taylor-made EASM tool, collect and analyse network intelligence from your sensors, and much more! Uses Nmap, Masscan, Zeek, p0f, ProjectDiscovery tools, etc";
    homepage = "https://github.com/ivre/ivre";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "ivre";
  };
}
```

A quick test run with `--help` prints the help page as expected. Since I am not familiar with ivre, I cannot confirm correct behavior for actual use cases.

Since I do not use ivre, I feel unfit to maintain this package. Do you feel comfortable maintaining it yourself?
