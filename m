From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Sun, 08 Dec 2024 20:51:22 +0000
Message-ID: <356796.rc1875042014@nixpkgs.nixlore.dev>
In-Reply-To: <356796.rc1875040861@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev> <356796.rc1875040861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#discussion_r1875042014
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/apparmor/default.nix b/nixos/tests/apparmor/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +              /etc/static/apparmor.d/sl: symbolic link to ${./sl_profile}
> +            ''}")
> +            machine.succeed("${getExe' pkgs.diffutils "diff"} -u /etc/static/apparmor.d/hello ${pkgs.writeText "expected.content" helloProfileContents}")
> +
> +
> +        with subtest("apparmorProfileEnforce"):
> +            machine.succeed("${getExe pkgs.hello} 1> /tmp/test-file")
> +            machine.fail("${lib.getExe' pkgs.util-linux "hexdump"} /tmp/test-file") # no access to /etc/os-release granted by apparmor

Oops, good catch! This is what midnight coding does to a brain, forgot to update the comment!
