From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Wed, 08 Jan 2025 00:30:27 +0000
Message-ID: <370753.rc1906188702@nixpkgs.nixlore.dev>
In-Reply-To: <370753.rc1906187552@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev> <370753.rc1906187552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#discussion_r1906188702
X-GitHub-Login: melvyn2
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

it's marked as broken already, so it should be fine to do the minimum to make it build, no? I don't think it can be removed as a dependency for seafile-server, even if it's not actually used.
