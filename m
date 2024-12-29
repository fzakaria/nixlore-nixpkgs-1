From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-compat: fix build by patching tests
Date: Sun, 29 Dec 2024 12:57:15 +0000
Message-ID: <368789.rc1899126639@nixpkgs.nixlore.dev>
In-Reply-To: <368789.rc1898891550@nixpkgs.nixlore.dev>
References: <368789@nixpkgs.nixlore.dev> <368789.rc1898891550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368789#discussion_r1899126639
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
> @@ -27,6 +28,15 @@ buildPythonPackage rec {
>      hash = "sha256-n/ICReG9nemyOjZ5AlJKsOEfvPt0GDGZbaXaW2Crld8=";
>    };
>  
> +  patches = [
> +    # Patch incompatibility between tests and ansible-core
> +    # TODO: remove when new release is out
> +    (fetchpatch2 {
> +      url = "https://github.com/ansible/ansible-compat/commit/39729217f41282884414c4b19f3c5156383fedc5.patch";

Ooops, thank you. Fixed.
