From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typesense: fix test failure due to initialization timing
Date: Sat, 06 Jan 2024 16:08:56 +0000
Message-ID: <279015.rc1443793426@nixpkgs.nixlore.dev>
In-Reply-To: <279015.patch.c6394f7c41e0@nixpkgs.nixlore.dev>
References: <279015@nixpkgs.nixlore.dev> <279015.patch.c6394f7c41e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279015#discussion_r1443793426
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/typesense.nix b/nixos/tests/typesense.nix
> @@ -18,6 +18,9 @@ in {
>    testScript = ''
>      machine.wait_for_unit("typesense.service")
>      machine.wait_for_open_port(${toString testPort})
> +    # Just waiting for the port is too fast for typesense to initialize the database
> +    # Wait a little more.
> +    machine.sleep(5)

I think either the service itself should support systemd notification, or we can use `wait_until_succeeds`, sleeping for a while is still unreliable on slow machines.
