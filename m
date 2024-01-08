From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/c2fmzq-server: allow setting bool settings to false
Date: Mon, 08 Jan 2024 09:17:52 +0000
Message-ID: <279479.rc1444326018@nixpkgs.nixlore.dev>
In-Reply-To: <279479.patch.7247d16af6a3@nixpkgs.nixlore.dev>
References: <279479@nixpkgs.nixlore.dev> <279479.patch.7247d16af6a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279479#discussion_r1444326018
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/c2fmzq.nix b/nixos/tests/c2fmzq.nix
> @@ -71,5 +72,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
>      with subtest("Test that PWA is served"):
>          msg = machine.succeed("curl -sSfL http://localhost:8080")
>          assert "c2FmZQ" in msg, f"Could not find 'c2FmZQ' in the output:\n{msg}"
> +
> +    with subtest("A setting with false value is properly passed"):
> +        machine.succeed("systemctl show -p ExecStart --value c2fmzq-server.service | grep -- '--licenses=false'");

```suggestion
        machine.succeed("systemctl show -p ExecStart --value c2fmzq-server.service | grep -F -- '--licenses=false'");
```
