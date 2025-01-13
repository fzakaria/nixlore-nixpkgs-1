From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-prctl: Fix build failure
Date: Mon, 13 Jan 2025 15:59:33 +0000
Message-ID: <372437.rc1913427060@nixpkgs.nixlore.dev>
In-Reply-To: <372437.rc1909570465@nixpkgs.nixlore.dev>
References: <372437@nixpkgs.nixlore.dev> <372437.rc1909570465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372437#discussion_r1913427060
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-prctl/default.nix b/pkgs/development/python-modules/python-prctl/default.nix
> @@ -18,7 +19,14 @@ buildPythonPackage rec {
> [...]
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    distutils
> +    pytestCheckHook
> +  ];
> +
> +  patchPhase = ''
> +    substituteInPlace test_prctl.py --replace 'sys.version[0:3]' '"cpython-%d%d" % (sys.version_info.major, sys.version_info.minor)'

Same, I just had copied and pasted out of the linked ticket. I've cleaned it up as per best practices now.
