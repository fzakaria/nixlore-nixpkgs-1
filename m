From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.libpcap: 1.11.0b7 -> 1.11.0b8
Date: Fri, 26 Apr 2024 20:05:01 +0000
Message-ID: <287759.rc1581483328@nixpkgs.nixlore.dev>
In-Reply-To: <287759.rc1581393130@nixpkgs.nixlore.dev>
References: <287759@nixpkgs.nixlore.dev> <287759.rc1581393130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287759#discussion_r1581483328
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libpcap/default.nix b/pkgs/development/python-modules/libpcap/default.nix
> @@ -42,8 +43,15 @@ buildPythonPackage rec {
> [...]
> -  # Project has tests, but I can't get them to run even outside of nix
> -  doCheck = false;
> +  preCheck = ''
> +    pushd tests
> +  '';
> +  postCheck = ''
> +    popd
> +  '';

Unfortunately that does not work, due to how the tests are written. If you don't change the working directory, it cannot find the `pcaptestutils.py` file  :/
