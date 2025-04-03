From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eza: minor clean up
Date: Thu, 03 Apr 2025 16:39:13 +0000
Message-ID: <395573.rc2027389336@nixpkgs.nixlore.dev>
In-Reply-To: <395573.patch.825099787fbf@nixpkgs.nixlore.dev>
References: <395573@nixpkgs.nixlore.dev> <395573.patch.825099787fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395573#discussion_r2027389336
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
> @@ -70,14 +70,14 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    maintainers = with maintainers; [
> +    maintainers = with lib.maintainers; [
>        cafkafk
>        _9glenda
>        sigmasquadron
>      ];
> -    platforms = platforms.unix ++ platforms.windows;
> +    platforms = with lib.platforms; unix ++ windows;

```suggestion
    platforms = with lib.systems.inspect; patternLogicalAnd patterns.isUnix patterns.isWindows
```
This is how you're *supposed* to do it, but for some reason I get an error: `«error: pattern conflict at path kernel: {"families":{"darwin":{"_type":"exec-format","name":"darwin"}}}{"_type":"kernel","execFormat":{"_type":"exec-format","name":"pe"},"families" {},"name":"windows"}»`

Also, for some reason which I do not understand, `isUnix` includes Windows.
```
[
  [
    {
      kernel = {
        families = {
          bsd = {
            _type = "exec-format";
            name = "bsd";
          };
        };
      };
    }
    {
      kernel = {
        families = {
          darwin = {
            _type = "exec-format";
            name = "darwin";
          };
        };
      };
    }
    {
      kernel = {
        _type = "kernel";
        execFormat = {
          _type = "exec-format";
          name = "elf";
        };
        families = { };
        name = "linux";
      };
    }
    {
      kernel = {
        _type = "kernel";
        execFormat = «repeated»;
        families = «repeated»;
        name = "solaris";
      };
    }
    {
      abi = {
        _type = "abi";
        name = "cygnus";
      };
      kernel = {
        _type = "kernel";
        execFormat = {
          _type = "exec-format";
          name = "pe";
        };
        families = «repeated»;
        name = "windows";
      };
    }
    {
      kernel = {
        _type = "kernel";
        execFormat = «repeated»;
        families = «repeated»;
        name = "redox";
      };
    }
  ]
  {
    kernel = «repeated»;
  }
]
```
So I guess all we need is
```suggestion
    platforms = lib.systems.inspect.patterns.isUnix;
```
