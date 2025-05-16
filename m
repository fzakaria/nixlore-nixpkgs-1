From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cirq: 1.4.1-unstable-2024-09-21 -> 1.5.0
Date: Fri, 16 May 2025 21:50:05 +0000
Message-ID: <407718.rc2093711798@nixpkgs.nixlore.dev>
In-Reply-To: <407718.rc2093696011@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev> <407718.rc2093696011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718#discussion_r2093711798
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq-rigetti/default.nix b/pkgs/development/python-modules/cirq-rigetti/default.nix
> @@ -1,46 +1,41 @@
> [...]
> -  ];
> -
> -  nativeCheckInputs = [ pytestCheckHook ];
> -
> -  disabledTestPaths = [
> -    # No need to test the version number
> -    "cirq_rigetti/_version_test.py"
> +    numpy_1

From the release notes: 
> Cirq-Rigetti needs to be installed explicitly using pip install cirq-rigetti as it is not included with the cirq installation anymore. Note that installation of Cirq-Rigetti requires a downgrade to Python 3.12 and NumPy-1.

Which is why I'm doing this wierdly regressive thing of building from PyPi instead of source. They're decoupling -regetti from the cirq-core lifecycle.

If there's a better way to do this, I'd love to hear it.
