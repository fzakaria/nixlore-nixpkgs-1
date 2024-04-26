From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.libpcap: 1.11.0b7 -> 1.11.0b8
Date: Fri, 26 Apr 2024 18:30:43 +0000
Message-ID: <287759.rc1581393130@nixpkgs.nixlore.dev>
In-Reply-To: <287759.patch.91514e00c077@nixpkgs.nixlore.dev>
References: <287759@nixpkgs.nixlore.dev> <287759.patch.91514e00c077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287759#discussion_r1581393130
X-GitHub-Login: pbsds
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

```suggestion
  pytestFlagsArray = [ "tests" ];
```
