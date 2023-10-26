From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 08:01:06 +0000
Message-ID: <263048.rc1372750924@nixpkgs.nixlore.dev>
In-Reply-To: <263048@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1372750924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloudpathlib/default.nix b/pkgs/development/python-modules/cloudpathlib/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-zfzTXUbVKVh9dEFUoL35YqypU7clyHhM0uxHg1TqY6M=";
> +  };
> +
> +  nativeBuildInputs = [ flit-core ];
> +  propagatedBuildInputs = lib.optionals (pythonOlder "3.11") [ typing-extensions ];
> +  # __main__.py: error: unrecognized arguments: --cov=cloudpathlib --cov-report=term --cov-report=html --cov-report=xml -n=auto

Just remove the --cov arguments from latest.ini/setup.cfg
