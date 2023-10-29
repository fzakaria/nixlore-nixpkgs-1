From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 29 Oct 2023 21:07:04 +0000
Message-ID: <264087.rc1375512577@nixpkgs.nixlore.dev>
In-Reply-To: <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1375512577
X-GitHub-Login: h7x4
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

nested subtests for only a single assert seems overkill. Let's just add the message to the assert itself?

```suggestion
        assert '"sdk_version": "${chipVersion}"' in output, (
          "CHIP version \"${chipVersion}\" not present in websocket message"
        )

        assert '"fabric_id": 7654' in output, (
            "fabric_id not propagated to server"
        )
```
