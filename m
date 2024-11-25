From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3Packages.local-attention
Date: Mon, 25 Nov 2024 20:52:47 +0000
Message-ID: <359108.c2499009818@nixpkgs.nixlore.dev>
In-Reply-To: <359108@nixpkgs.nixlore.dev>
References: <359108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359108#issuecomment-2499009818
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on nixos-unstable
```nix
{
  lib,
  python3Packages,
  fetchurl,
}:
python3Packages.buildPythonPackage rec {
  pname = "local-attention";
  version = "1.9.15";

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/86/88/1a952205a1f40c38ff3c956d245ff4f0579208ba5859c05124b2d937dcc5/local_attention-1.9.15-py3-none-any.whl";
    sha256 = "sha256-0wVb24fBqKaMZ5W4SbRT6pwq2w3EJtcvcb1T+Evm4Ns=";
  };

  format = "wheel";

  propagatedBuildInputs = with python3Packages; [
    # numpy
    # scipy
    # psutil
    # # clipboard
    # matplotlib
    # keyboard
  ];

  meta = with lib; {
    description = "Local attention, window with lookback, for language modeling";
    homepage = "https://github.com/lucidrains/local-attention";
    license = licenses.mit;
  };
}

```
