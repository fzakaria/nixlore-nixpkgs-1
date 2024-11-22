From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyobjc-core: init at 10.3.1
Date: Fri, 22 Nov 2024 05:31:07 +0000
Message-ID: <358063.rc1853308760@nixpkgs.nixlore.dev>
In-Reply-To: <358063.patch.8280e2e22e96@nixpkgs.nixlore.dev>
References: <358063@nixpkgs.nixlore.dev> <358063.patch.8280e2e22e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358063#discussion_r1853308760
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    (fetchpatch {
> +      name = "002-splitsig.patch";
> +      url = "https://github.com/ronaldoussoren/pyobjc/commit/190fe5368a431e518921b9fc2dc9d9f221333924.patch";
> +      stripLen = 1;
> +      sha256 = "sha256-lzhPwN8SnLYmFWofsgX5lG6Kh6288xFRvFlmgN+exCM=";
> +    })
> +    # Fix or skip problematic tests
> +    ./patches/001-test_sockaddr.patch

is it possible to replace these with disabledTests ? 

https://nixos.org/manual/nixpkgs/unstable/#using-pytestcheckhook
