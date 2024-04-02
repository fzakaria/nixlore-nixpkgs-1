From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Tue, 02 Apr 2024 13:37:15 +0000
Message-ID: <286125.rc1547902559@nixpkgs.nixlore.dev>
In-Reply-To: <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.patch.b556b8b378c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1547902559
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  disabled = pythonOlder "3.8";
> +
> +  nativeBuildInputs = [ cmake ninja scikit-build setuptools ];
> +  buildInputs = [ eigen ];
> +  dontUseCmakeBuildDir = true;
> +
> +  postBuild = ''
> +    # build tests

Or should it be `preCheck`? Since it's only for the tests.
