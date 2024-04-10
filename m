From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: spring cleaning
Date: Wed, 10 Apr 2024 16:35:42 +0000
Message-ID: <300757.rc1559771633@nixpkgs.nixlore.dev>
In-Reply-To: <300757.patch.7b602cff5c26@nixpkgs.nixlore.dev>
References: <300757@nixpkgs.nixlore.dev> <300757.patch.7b602cff5c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300757#discussion_r1559771633
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
> @@ -34,6 +34,13 @@ in
>                Sets the [`meta.broken`](https://nixos.org/manual/nixpkgs/stable/#var-meta-broken) attribute on the [{option}`test`](#test-opt-test) derivation.
>              '';
>            };
> +          platforms = lib.mkOption {
> +            type = types.listOf types.raw;
> +            default = lib.platforms.linux;

We also support darwin; to be added in
- https://github.com/NixOS/nixpkgs/pull/303150.
