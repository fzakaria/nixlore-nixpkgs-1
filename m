From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos: fix some remaining consequences of network-online.target dep fix
Date: Tue, 23 Jan 2024 01:51:49 +0000
Message-ID: <282795.rc1462635204@nixpkgs.nixlore.dev>
In-Reply-To: <282795.rc1462531665@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev> <282795.rc1462531665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795#discussion_r1462635204
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/goss.nix b/nixos/tests/goss.nix
> @@ -43,8 +43,14 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
> [...]
> +    # due to incomprehensible race conditions, somehow goss fails to get
> +    # answers out of systemctl about systemd-journald being up, despite this
> +    # being more or less impossible.
> +    machine.sleep(5)
> +
>      with subtest("returns health status"):
>        result = json.loads(machine.succeed("curl -sS http://localhost:8080/healthz"))
> +      print(result)

Yeah, it was left in so the test is debuggable if it fails in the future, since it doesn't print out the failures.
