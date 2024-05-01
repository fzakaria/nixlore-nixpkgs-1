From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fixes to packages i maintain
Date: Wed, 01 May 2024 14:58:21 +0000
Message-ID: <308047.rc1586393030@nixpkgs.nixlore.dev>
In-Reply-To: <308047.rc1586230120@nixpkgs.nixlore.dev>
References: <308047@nixpkgs.nixlore.dev> <308047.rc1586230120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308047#discussion_r1586393030
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amaranth-boards/default.nix b/pkgs/development/python-modules/amaranth-boards/default.nix
> @@ -20,8 +20,8 @@ buildPythonPackage rec {
>      hash = "sha256-dwZCKMJnEY9RjzkcJ9r3TEC7W+Wfi/P7Hjl4/d60/qo=";
>    };
>  
> -  nativeBuildInputs = [ setuptools-scm ];
> -  propagatedBuildInputs = [ setuptools amaranth ];
> +  nativeBuildInputs = [ setuptools setuptools-scm ];
> +  dependencies = [ setuptools amaranth ];

as i understand, `nativeBuildInputs` adds the /bin paths to `PATH` while `buildInputs` adds /lib and /include to their respective environment variables.
If the package is built in a cross setup, we want to use the build variant of setuptools, but for propagation we want the target host variant.
