From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Mon, 04 Mar 2024 19:54:39 +0000
Message-ID: <278981.rc1511719085@nixpkgs.nixlore.dev>
In-Reply-To: <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev> <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#discussion_r1511719085
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mollysocket/package.nix b/pkgs/by-name/mo/mollysocket/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    openssl
> +    sqlite
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  # tests interact with Signal servers
> +  doCheck = false;

We could disable individual tests here, not all of them try to connect somewhere:

```suggestion
  checkFlags = [
    # These tests try to contact DNS / Signal Servers
    "--skip=config::tests::check_wildcard_endpoint"
    "--skip=utils::post_allowed::tests::test_allowed"
    "--skip=utils::post_allowed::tests::test_not_allowed"
    "--skip=utils::post_allowed::tests::test_post"
    "--skip=ws::tls::tests::connect_untrusted_server"
    "--skip=ws::tls::tests::connect_trusted_server"
  ];
```
