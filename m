From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: fix failing build
Date: Sat, 28 Oct 2023 07:45:55 +0000
Message-ID: <263548.rc1375193987@nixpkgs.nixlore.dev>
In-Reply-To: <263548.rc1375160295@nixpkgs.nixlore.dev>
References: <263548@nixpkgs.nixlore.dev> <263548.rc1375160295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263548#discussion_r1375193987
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
> @@ -17,18 +19,18 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "r0x0r";
> -    repo = "pywebview";
> -    rev = "refs/tags/${version}";
> -    hash = "sha256-8BkbO7C8cYDIQWWCKaXFjfD45L5KVG1tDZJl+uW5g9g=";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-BI6JyYKESAGOsn1Q1G+0p75M3AJOTaz48DU72hfqSoE=";

Yes. `setuptools-scm` needs some metadata that GitHub's source archives don't provide. The error you would get otherwise tells you to either clone the Git repo or download a source archive from PyPI.
