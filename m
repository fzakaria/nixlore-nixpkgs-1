From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/looking-glass: init module
Date: Sun, 09 Jun 2024 04:49:51 +0000
Message-ID: <318204.rc1632167258@nixpkgs.nixlore.dev>
In-Reply-To: <318204.patch.cf0e472aab4a@nixpkgs.nixlore.dev>
References: <318204@nixpkgs.nixlore.dev> <318204.patch.cf0e472aab4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318204#discussion_r1632167258
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/looking-glass/default.nix b/nixos/modules/programs/looking-glass/default.nix
> @@ -0,0 +1,188 @@
> [...]
> +  generateConfig = settings: lib.generators.toINI {
> +    mkKeyValue = lib.generators.mkKeyValueDefault {
> +      mkValueString = v:
> +        if (true == v) then "yes"
> +        else if (false == v) then "no"
> +        else (lib.generators.mkValueStringDefault {} v);
> +    } "=";
> +  } settings;

It is not recommended to add all config options of a specific program into its NixOS module due to issues such as maintenance burden.  For more info, [rfc 42][rfc] is a good read.

Only some important settings should be defined in the NixOS module.  This [doc] guides you how to do so and here is an [example][example].

[rfc]: https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
[doc]: https://nixos.org/manual/nixos/unstable/#sec-settings-options
[example]: https://nixos.org/manual/nixos/unstable/#sec-settings-attrs-options
