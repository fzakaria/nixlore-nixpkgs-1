From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pwncat-cs
Date: Thu, 27 Mar 2025 16:49:33 +0000
Message-ID: <393774.c2758741274@nixpkgs.nixlore.dev>
In-Reply-To: <393774@nixpkgs.nixlore.dev>
References: <393774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393774#issuecomment-2758741274
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a rough start:

> `pwncat`

```nix
{
  lib,
  python3Packages,
  fetchFromGitHub,
}:

python3Packages.buildPythonApplication rec {
  pname = "pwncat-cs";
  version = "0.5.4";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "calebstewart";
    repo = "pwncat";
    tag = "v${version}";
    hash = "sha256-tKtij53ezkycDjrQLw8tCsAS4pUOS2jeC4gvGJJ6yuY=";
  };

  build-system = with python3Packages; [
    poetry-core
  ];

  dependencies = with python3Packages; [
    jinja2
    pynacl
    zodb3
    netifaces
    paramiko-ng
    prompt-toolkit
    pycryptodome
    python-rapidjson
    requests
    rich
    zodburi
  ];

  pythonRelaxDeps = [
    "packaging"
    "rich"
  ];

  # Tests requires to start containers
  doCheck = false;

  meta = {
    description = "Fancy reverse and bind shell handler";
    license = lib.licenses.mit;
  };
}
```

> `zeo`
```cs
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pytestCheckHook,
  setuptools,
  zodb,
  transaction,
  persistent,
  zc-lockfile,
  zconfig,
  zdaemon,
  zope-interface,
  zope-testing
}:

buildPythonPackage rec {
  pname = "zeo";
  version = "6.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "zopefoundation";
    repo = "ZEO";
    tag = version;
    hash = "sha256-wFfIMUzWTSVKsVyJQkckrJ+r/9uLteuCB1B4cQP9Sb8=";
  };

  build-system = [ setuptools ];

  dependencies = [
    zodb
    transaction
    persistent
    zc-lockfile
    zconfig
    zdaemon
    zope-interface
  ];

  nativeCheckInputs = [
    pytestCheckHook
    zope-testing
  ];

  meta = {
    description = "ZODB Client-Server framework ";
    homepage = "https://github.com/zopefoundation/ZEO";
    license = lib.licenses.zpl21;
  };
}
```

> `zodburi`

> [!NOTE]
> license to investigate

```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  pytestCheckHook,
  setuptools,

  zodb,
  zconfig,
  zeo,
}:

buildPythonPackage rec {
  pname = "zodburi";
  version = "3.0.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Pylons";
    repo = "zodburi";
    tag = version;
    hash = "sha256-1NX41nkyz8dpV14uD5+6aOMq/tFsf+DVzHfKKcEzoY0=";
  };

  build-system = [ setuptools ];

  dependencies = [
    zodb
    zconfig
    zeo
  ];

  nativeCheckInputs = [ pytestCheckHook ];

  meta = {
    description = "Construct ZODB storage instances from URIs";
    homepage = "https://docs.pylonsproject.org/projects/zodburi/en/latest/";
    downloadPage = "https://github.com/Pylons/zodburi";
  };
}
```

> `paramiko-ng`
```nix
{
  lib,
  bcrypt,
  buildPythonPackage,
  cryptography,
  fetchFromGitHub,
  gssapi,
  invoke,
  pyasn1,
  pynacl,
  pytestCheckHook,
  setuptools,
}:

buildPythonPackage rec {
  pname = "paramiko-ng";
  version = "2.9.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ploxiln";
    repo = "paramiko-ng";
    tag = version;
    hash = "sha256-WYq2MGoXNxbiSgQkOtyAUlkrPxad6AiG6zC1i58wJ94=";
  };

  build-system = [ setuptools ];

  dependencies = [
    bcrypt
    cryptography
    pynacl
    pyasn1
    gssapi
    invoke
  ];

  nativeCheckInputs = [ pytestCheckHook ];

  pythonImportsCheck = [ "paramiko" ];

  meta = {
    homepage = "https://github.com/ploxiln/paramiko-ng";
    description = "Python SSHv2 protocol library (paramiko fork)";
    license = lib.licenses.lgpl21Plus;
  };
}
```
