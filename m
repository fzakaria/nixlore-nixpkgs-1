From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: esbonio
Date: Mon, 26 May 2025 14:25:54 +0000
Message-ID: <373667.c2909926413@nixpkgs.nixlore.dev>
In-Reply-To: <373667@nixpkgs.nixlore.dev>
References: <373667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373667#issuecomment-2909926413
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fortunately, my devious plans did not come to fruition. Here's the derivation; someone else can PR it and maintain it.
```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  lsprotocol,
  platformdirs,
  pygls,
  pyspellchecker,
  pytest-lsp,
  setuptools,
  sphinx,
  websockets,
}:

buildPythonPackage rec {
  pname = "esbonio";
  version = "0.16.5";
  format = "pyproject";

  src = fetchFromGitHub {
    owner = "swyddfa";
    repo = "esbonio";
    tag = "esbonio-language-server-v${version}";
    hash = "sha256-V2rk//PtDBjUQwo3wL8UVHrNIXBb72Qgu/Ab+lcg6OM=";
  };

  sourceRoot = "${src.name}/lib/esbonio";

  build-system = [ setuptools ];

  nativeBuildInputs = [
    hatchling
  ];

  dependencies = [
    lsprotocol
    platformdirs
    pygls
    pyspellchecker
    sphinx
    websockets
  ];

  pythonImportsCheck = [ "esbonio.server" ];
  nativeCheckInputs = [ pytest-lsp ];

  meta = {
    description = "Language server for working with Sphinx projects";
    homepage = "https://github.com/swyddfa/esbonio";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "esbonio";
  };
}
```
