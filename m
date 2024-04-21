From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: expose UsePAM and PrintMotd as options
Date: Sun, 21 Apr 2024 15:23:11 +0000
Message-ID: <305742.rc1573818060@nixpkgs.nixlore.dev>
In-Reply-To: <305742.patch.2e51a2fd0397@nixpkgs.nixlore.dev>
References: <305742@nixpkgs.nixlore.dev> <305742.patch.2e51a2fd0397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305742#discussion_r1573818060
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
> @@ -209,5 +226,15 @@ in {
> [...]
> +
> +    with subtest("no-pam"):
> +        client.succeed(
> +            "cat ${snakeOilPrivateKey} > privkey.snakeoil"
> +        )
> +        client.succeed("chmod 600 privkey.snakeoil")
> +        client.succeed(
> +            "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil server true",

Oops, I just realised that despite me intending for this test to test the `server_nopam` machine, it instead tests the `server` machine. I'll fix that.
