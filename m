From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Wed, 08 Jan 2025 04:21:32 +0000
Message-ID: <370753.rc1906449729@nixpkgs.nixlore.dev>
In-Reply-To: <370753.rc1906187552@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev> <370753.rc1906187552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#discussion_r1906449729
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -87,6 +87,12 @@ buildPythonPackage rec {
> [...]
>      "test_load_external"
>      "test_conf_syslog"
> +
> +    # Caused by pyopenssl update to 24.3.0
> +    # https://github.com/IdentityPython/pysaml2/issues/975
> +    "test_encrypted_response_6"
> +    "test_validate_cert_chains"
> +    "test_validate_with_root_cert"

I'm sorry, I noticed I'm lost. If my comment doesn't make sense feel free to ignore it, but it appears seafile-server doesn't depend on pysaml2 at all? `nix build github:NixOS/nixpkgs/3d8dc15ab30b5fa6f20e42c357817e337ee0ba3a#seafile-server` (i.e. skipping the second commit of your PR) seems to build just fine.
