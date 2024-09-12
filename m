From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Thu, 12 Sep 2024 20:03:41 +0000
Message-ID: <334674.rc1757507325@nixpkgs.nixlore.dev>
In-Reply-To: <334674.patch.301d342dca3d@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev> <334674.patch.301d342dca3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#discussion_r1757507325
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-core/default.nix b/pkgs/development/python-modules/proton-core/default.nix
> @@ -33,14 +35,13 @@ buildPythonPackage rec {
> [...]
> -    substituteInPlace setup.cfg \
> -      --replace "--cov=proton --cov-report html --cov-report term" ""
> -  '';
> -
>    pythonImportsCheck = [ "proton" ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  dependencies = [

This is why pytestCheckPhase is being run:

```suggestion
  nativeCheckInputs = [
```
