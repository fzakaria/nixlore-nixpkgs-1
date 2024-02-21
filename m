From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkinsapi: fix build
Date: Wed, 21 Feb 2024 20:52:50 +0000
Message-ID: <289972.rc1498297737@nixpkgs.nixlore.dev>
In-Reply-To: <289972.patch.cbcfe42c0d4d@nixpkgs.nixlore.dev>
References: <289972@nixpkgs.nixlore.dev> <289972.patch.cbcfe42c0d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289972#discussion_r1498297737
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
> @@ -8,20 +8,22 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
>      hash = "sha256-JGqYpj5h9UoV0WEFyxVIjFZwc030HobHrw1dnAryQLk=";
>    };
>  
>    nativeBuildInputs = [
> +    setuptools # test need pkg_resources

If this is only needed by tests, can it be moved to `nativeCheckInputs`?
