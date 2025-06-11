From: "IceDBorn" <IceDBorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: me3
Date: Wed, 11 Jun 2025 15:44:25 +0000
Message-ID: <415378.c2963331077@nixpkgs.nixlore.dev>
In-Reply-To: <415378@nixpkgs.nixlore.dev>
References: <415378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415378#issuecomment-2963331077
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I have so far for the windows part:

```nix
{
  fetchFromGitHub,
  lib,
  pkgsCross,
}:

pkgsCross.mingwW64.rustPlatform.buildRustPackage rec {
  name = "me3";
  version = "0.6.0-prerelease";

  src = fetchFromGitHub {
    owner = "garyttierney";
    repo = name;
    tag = "v${version}";
    sha256 = "sha256-YMiFtKzvM4NZa4ego6mFECLfN2d7LZT7Hgh/wKs5yyM=";
  };

  cargoHash = "sha256-3cyP5LypOeei7avze0wm+uE794oKI/zq4VvrlNClUCY=";

  doCheck = false;

  meta = {
    description = "A tool that extends the functionality of FROMSOTWARE games running on Windows and Linux via Proton.";
    homepage = "https://github.com/garyttierney/me3";
    license = lib.licenses.mit;
  };
}
```

Here's the linux cli part:

```nix
{
  fetchFromGitHub,
  lib,
  rustPlatform,
}:

rustPlatform.buildRustPackage rec {
  name = "me3-cli";
  version = "0.6.0-prerelease";

  src = fetchFromGitHub {
    owner = "garyttierney";
    repo = name;
    tag = "v${version}";
    sha256 = "sha256-YMiFtKzvM4NZa4ego6mFECLfN2d7LZT7Hgh/wKs5yyM=";
  };

  cargoHash = "sha256-3cyP5LypOeei7avze0wm+uE794oKI/zq4VvrlNClUCY=";

  cargoBuildFlags = [
    "--package"
    "me3-cli"
  ];

  meta = {
    description = "A tool that extends the functionality of FROMSOTWARE games running on Windows and Linux via Proton.";
    homepage = "https://github.com/garyttierney/me3";
    license = lib.licenses.mit;
  };
}
```

The problem is that we have to use rust nightly for windows and I'm not aware of a way to do so, acceptable by nixpkgs.

Edit:
I'm pretty sure that a package which uses overlays to build with nightly won't be accepted by nixpkgs, the only solution I can see is providing a flake for users.
