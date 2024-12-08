From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Sun, 08 Dec 2024 20:46:47 +0000
Message-ID: <356796.rc1875040861@nixpkgs.nixlore.dev>
In-Reply-To: <356796.patch.b27f064b5418@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev> <356796.patch.b27f064b5418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#discussion_r1875040861
X-GitHub-Login: symphorien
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

```suggestion
            machine.fail("${lib.getExe' pkgs.util-linux "hexdump"} /tmp/test-file") # no access to /tmp/test-file granted by apparmor
```
unless I missed something
