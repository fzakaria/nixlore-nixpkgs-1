From: "FormindVER" <FormindVER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mitm6
Date: Wed, 14 Jan 2026 13:11:49 +0000
Message-ID: <425338.c3749506309@nixpkgs.nixlore.dev>
In-Reply-To: <425338@nixpkgs.nixlore.dev>
References: <425338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425338#issuecomment-3749506309
X-GitHub-Login: FormindVER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone encounters this issue, it is just a matter of pinning python version to python312 (last version supporting futures). At least for now that works.

```
{
  lib,
  fetchPypi,
  python312,
}:

python312.pkgs.buildPythonApplication rec {
  pname = "mitm6";
  version = "0.3.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-g+eFcJdgP7CQ6ntN17guJa4LdkGIb91mr/NKRPIukP8=";
  };

  build-system = with python312.pkgs; [ setuptools ];

  dependencies = with python312.pkgs; [
    future
    netifaces
    scapy
    twisted
  ];

  # No tests exist for mitm6.
  doCheck = false;

  pythonImportsCheck = [ "mitm6" ];

  meta = {
    description = "DHCPv6 network spoofing application";
    homepage = "https://github.com/dirkjanm/mitm6";
    license = lib.licenses.gpl2Only;
    maintainers = with lib.maintainers; [ fab ];
    mainProgram = "mitm6";
  };
}

```
