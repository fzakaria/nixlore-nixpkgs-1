From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simplicial: init at 1.0.1
Date: Thu, 26 Oct 2023 10:17:36 +0000
Message-ID: <263448.rc1372929227@nixpkgs.nixlore.dev>
In-Reply-To: <263448.patch.4be2f8d3ed26@nixpkgs.nixlore.dev>
References: <263448@nixpkgs.nixlore.dev> <263448.patch.4be2f8d3ed26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263448#discussion_r1372929227
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplicial/default.nix b/pkgs/development/python-modules/simplicial/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-o9YoswTthqW+xMrIrSMscRPnqz9A0EGQMXlbuIZ0OWE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel
> +    pytestCheckHook

The `wheel` package is unnecessary here, as it is provided by the build-backend.

The `pytestCheckHook` needs to go into `nativeCheckinputs`. Please create that list below `pythonImportsCheck`.
