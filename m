From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Wed, 08 Jan 2025 07:56:44 +0000
Message-ID: <370753.rc1906654583@nixpkgs.nixlore.dev>
In-Reply-To: <370753.rc1906187552@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev> <370753.rc1906187552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#discussion_r1906654583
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

Ah. I see. Yeah indeed, you probably want a separate PR for seahub / pysaml2.

This PR is all good now.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370753`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- seahub

  :white_check_mark: 2 packages built:

- seafile-server (python312Packages.seaserv)
- python313Packages.seaserv
