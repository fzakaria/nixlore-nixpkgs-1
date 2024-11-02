From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pastedeploy: 3.0.1 -> 3.1
Date: Sat, 02 Nov 2024 21:14:16 +0000
Message-ID: <341434.rc1826837625@nixpkgs.nixlore.dev>
In-Reply-To: <341434.rc1826577552@nixpkgs.nixlore.dev>
References: <341434@nixpkgs.nixlore.dev> <341434.rc1826577552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341434#discussion_r1826837625
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paste/default.nix b/pkgs/development/python-modules/paste/default.nix
> @@ -26,7 +26,9 @@ buildPythonPackage rec {
>      patchShebangs tests/cgiapp_data/
>    '';
>  
> -  propagatedBuildInputs = [
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
>      setuptools

Thank you for the review!
Yes, `setuptools` is required for `pkg_resources`, see https://github.com/pasteorg/paste/blob/bc1753b00c5f342d28b1af73cd4f662b206c1f37/setup.py#L58
