From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Mon, 15 Jan 2024 21:42:10 +0000
Message-ID: <264087.rc1452759401@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1375512577@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1375512577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1452759401
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matter-server.nix b/nixos/tests/matter-server.nix
> @@ -0,0 +1,46 @@
> [...]
> +        output = machine.succeed("echo \"\" | ${pkgs.websocat}/bin/websocat ws://localhost:1234/ws")
> +        machine.log(output)
> +
> +        with subtest("Check CHIP version \"${chipVersion}\" present in websocket message"):
> +            assert '"sdk_version": "${chipVersion}"' in output
> +
> +        with subtest("Check fabric ID propagates to server"):
> +            assert '"fabric_id": 7654' in output

Done. Thanks for the suggestion — I successfully evade python most of the time, so I was not aware of this syntax.
