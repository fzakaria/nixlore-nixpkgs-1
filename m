From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Wed, 08 Jan 2025 00:28:14 +0000
Message-ID: <370753.rc1906187552@nixpkgs.nixlore.dev>
In-Reply-To: <370753@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#discussion_r1906187552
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

Probably better not to skip the pysaml2 tests, that package is actually broken independently of seafile-server. See https://github.com/NixOS/nixpkgs/issues/367976#issuecomment-2564061461
