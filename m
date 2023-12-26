From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/systemtap: fix and test
Date: Tue, 26 Dec 2023 03:51:15 +0000
Message-ID: <276840.rc1436221910@nixpkgs.nixlore.dev>
In-Reply-To: <276840.patch.1e6d7bb1daef@nixpkgs.nixlore.dev>
References: <276840@nixpkgs.nixlore.dev> <276840.patch.1e6d7bb1daef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276840#discussion_r1436221910
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemtap.nix b/nixos/tests/systemtap.nix
> @@ -0,0 +1,56 @@
> [...]
> +            output = machine.succeed("stap ${stapScript} 2>&1")
> +
> +        with subtest("Ensure that expected output from stap script is there"):
> +            assert "println works\n" == output, "println works\n != " + output
> +      '';
> +  }) args);
> +
> +  ## TODO shared infra with ../kernel-generic.nix

How to best share the test harness for multiple kernels?
