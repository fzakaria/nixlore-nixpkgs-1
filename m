From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.consul: 1.7.1 -> 1.9.0
Date: Sat, 12 Dec 2026 17:49:46 +0000
Message-ID: <581789.rc4899775905@nixpkgs.nixlore.dev>
In-Reply-To: <581789.rc4644826860@nixpkgs.nixlore.dev>
References: <581789@nixpkgs.nixlore.dev> <581789.rc4644826860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581789#discussion_r4899775905
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/consul/default.nix b/pkgs/development/python-modules/consul/default.nix
> @@ -111,6 +103,43 @@ buildPythonPackage rec {
> [...]
> +    "test_acl_token_expiration_ttl"
> +    "test_acl_bootstrap_already_done"
> +    "test_acl_login_unknown_auth_method"
> +    "test_acl_logout_invalid_token"
> +    "test_acl_role_crud"
> +    "test_acl_role_permission_denied"
> +    "test_acl_auth_method_crud"
> +    "test_acl_binding_rule_crud"

It took me some time, but I think I have a satisfying solution now. I extended the patch for commenting out some Docker imports with `pytest.skip`s to the test fixtures. Every test that uses the fixtures for setting up the Docker container is thus automatically skipped. I think the file is reasonably stable to not break too often on updates and we do not need to manually maintain a list of all Docker-dependent tests.
