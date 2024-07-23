From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Tue, 23 Jul 2024 18:57:36 +0000
Message-ID: <322593.rc1688555824@nixpkgs.nixlore.dev>
In-Reply-To: <322593.rc1684574542@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.rc1684574542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1688555824
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-q8OKNR+MAG009+5fP2SN5ePs9kVcxdds/YidKRzfP04=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  propagatedBuildInputs = [
> +    glanceclient
> +  ];

`glanceclient` is a Python runtime dependency, so it should go in `dependencies`

`build-system` and `dependencies` were introduced recently to separate runtime & build time Python dependencies, and solve dependency propagation in Python.

> When should I use dependencies instead of propagatedBuildInputs ? Should, in python packing, propagatedBuildInputs be used ?

If I am not mistaken,

* `build-system` is for build-time Python dependencies only (`setup_requires`)
* `dependencies` is for runtime Python dependencies only (`install_requires`)
* `propagatedBuildInputs` can be used if your package relies on a runtime dependency that is not a Python dependency for a Python package

You can find more documentation/information here:
* https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
* https://github.com/NixOS/nixpkgs/pull/271597
