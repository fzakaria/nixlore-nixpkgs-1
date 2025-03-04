From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Tue, 04 Mar 2025 21:03:15 +0000
Message-ID: <386368.rc1980226346@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1980110475@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1980110475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1980226346
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,217 @@
> [...]
> +    panicOnChecksumMismatch = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = ''
> +        Whether or not checksum validation failure should be a fatal
> +        error at boot time.
> +      '';
> +    };

There is no problem with that, I believe.

```nix
    validateChecksums = mkEnableOption null // {
      default = true;
      description = ''
        Whether to validate file checksums before booting.
      '';
    };
```
