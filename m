From: "gerasiov" <gerasiov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crashdump: Add option to pass architecture options to crashdump
Date: Sun, 11 Jan 2026 12:36:49 +0000
Message-ID: <377370.rc2679505042@nixpkgs.nixlore.dev>
In-Reply-To: <377370.patch.03eb498db589@nixpkgs.nixlore.dev>
References: <377370@nixpkgs.nixlore.dev> <377370.patch.03eb498db589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377370#discussion_r2679505042
X-GitHub-Login: gerasiov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/crashdump.nix b/nixos/modules/misc/crashdump.nix
> @@ -45,6 +45,16 @@ in
> [...]
>            '';
>          };
> +        architectureOptions = lib.mkOption {
> +          type = lib.types.listOf lib.types.str;
> +          default = [
> +            "--reset-vga"
> +            "--console-vga"
> +          ];

```suggestion
          default = if ${pkgs.system} == "x86_64-linux" then [
            "--reset-vga"
            "--console-vga"
          ] else [];
```
