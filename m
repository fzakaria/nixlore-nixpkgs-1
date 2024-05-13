From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Mon, 13 May 2024 02:36:10 +0000
Message-ID: <310701.rc1597805370@nixpkgs.nixlore.dev>
In-Reply-To: <310701.patch.46acfdd4a070@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.patch.46acfdd4a070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1597805370
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwinput/default.nix b/pkgs/development/python-modules/pwinput/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-yhqL0G4ohy11Hb1BMthjcSfCW0COo6NJN3MUpUkUJvM=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +  propagatedBuildInputs = [ pytest ];

https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters

Also, shouldn't pytest be in `nativeCheckInputs`, but what's the purpose for it being here if `doCheck` is set to `false`?
