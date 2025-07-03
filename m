From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Thu, 03 Jul 2025 19:43:53 +0000
Message-ID: <420566.rc2183634501@nixpkgs.nixlore.dev>
In-Reply-To: <420566.patch.17b2a0ed5a69@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev> <420566.patch.17b2a0ed5a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#discussion_r2183634501
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    cmake
> +    ninja
> +  ];
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +  preBuild = ''

Please format the file like all the others regarding newlines. Look around in a few files, you will see something roughly like this:

```suggestion
buildPythonPackage rec {
  pname = "pynng";
  version = "0.8.1";
  format = "setuptools";
  
  src = fetchFromGitHub {
    owner = "codypiersall";
    repo = "pynng";
    rev = "2179328f8a858bbb3e177f66ac132bde4a5aa859";
    sha256 = "sha256-TxIVcqc+4bro+krc1AWgLdZKGGuQ2D6kybHnv5z1oHg=";
  };
  
  nativeBuildInputs = [
    cmake
    ninja
  ];
  
  build-system = [
    setuptools
    setuptools-scm
  ];
  
  preBuild = ''
```

(the remainder of the file, too, not only what I commented on)
