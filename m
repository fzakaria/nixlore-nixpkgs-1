From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.huawei_solar: init at 1.4.1
Date: Sun, 01 Dec 2024 23:37:21 +0000
Message-ID: <360835.rc1865056730@nixpkgs.nixlore.dev>
In-Reply-To: <360835.patch.6e1b99d52d03@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev> <360835.patch.6e1b99d52d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835#discussion_r1865056730
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/huawei-solar/default.nix b/pkgs/development/python-modules/huawei-solar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +  dependencies = with python3.pkgs; [
> +    backoff
> +    pytz
> +    pymodbus
> +    typing-extensions
> +    pyserial-asyncio
> +  ];

Consume the arguments in the function arguments. This is necessary so we get the correct version for the various versioned python package sets (python3{9,10,11,12,13,14}Packages).


```suggestion
{
  lib,
  buildPythonPackage
  fetchFromGitLab,
  hatchling
  hatch-vcs
  backoff
  pytz
  pymodbus
  pyserial-asyncio
  typing-extensions
}:

python3.pkgs.buildPythonPackage rec {
  pname = "huawei-solar";
  version = "2.3.0";
  pyproject = true;

  src = fetchFromGitLab {
    owner = "Emilv2";
    repo = pname;
    rev = version;
    hash = "sha256-PcpyyEH3Ad9oyr4aPlUgxU5S/NPoIDUZj+Ncs7FXhVA=";
  };

  build-system = [
    hatchling
    hatch-vcs
  ];

  dependencies = [
    backoff
    pytz
    pymodbus
    pyserial-asyncio
    typing-extensions
  ];
```
