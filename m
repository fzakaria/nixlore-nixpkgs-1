From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pynitrokey: 0.4.50 -> 0.6.0
Date: Mon, 07 Oct 2024 13:59:19 +0000
Message-ID: <346709.rc1790284221@nixpkgs.nixlore.dev>
In-Reply-To: <346709.patch.f4534b691ad4@nixpkgs.nixlore.dev>
References: <346709@nixpkgs.nixlore.dev> <346709.patch.f4534b691ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346709#discussion_r1790284221
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
> @@ -40,7 +40,7 @@ buildPythonPackage {
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-BIBwIYxoUcK7E69REcu/qmrpNlyYwnA7Im3iRSsWlnA=";
> +    hash = "sha256-pY6ATORZDPGRnkN6dse1s/DzQRpplDbPAGUHU4E7U9M=";
>    };
>  
>    propagatedBuildInputs = [

```suggestion
  build-system = [ flit-core ];

  dependencies = [
```
Could you add `build-system` to use a modern builder and rename `propagatedBuildInputs` to `dependencies`?

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
