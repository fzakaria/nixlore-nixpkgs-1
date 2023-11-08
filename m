From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: nixos/luks: Allow for many key files
Date: Wed, 08 Nov 2023 02:14:16 +0000
Message-ID: <266169.rc1385872944@nixpkgs.nixlore.dev>
In-Reply-To: <266169.patch.ed9be831da78@nixpkgs.nixlore.dev>
References: <266169@nixpkgs.nixlore.dev> <266169.patch.ed9be831da78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266169#discussion_r1385872944
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -620,22 +620,11 @@ in
> [...]
> -          };
> -
>            tryEmptyPassphrase = mkOption {
>              default = false;
>              type = types.bool;
>              description = lib.mdDoc ''
> -              If keyFile fails then try an empty passphrase first before
> +              If the key file does not exit then try an empty passphrase first before

```suggestion
              If the key file fails to appear then try an empty passphrase first before
```
