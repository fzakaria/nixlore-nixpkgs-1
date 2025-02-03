From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hylafaxplus: 7.0.9 -> 7.0.10, misc improvements (also module)
Date: Mon, 03 Feb 2025 20:17:23 +0000
Message-ID: <376418.rc1939970745@nixpkgs.nixlore.dev>
In-Reply-To: <376418.rc1938563029@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev> <376418.rc1938563029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418#discussion_r1939970745
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/systemd.nix b/nixos/modules/services/networking/hylafax/systemd.nix
> @@ -7,12 +7,30 @@
> [...]
>    inherit (lib) mkIf mkMerge;
> -  inherit (lib) concatStringsSep optionalString;
> +  inherit (lib)
> +    concatLines
> +    concatStringsSep
> +    escapeShellArgs
> +    optionalString
> +    ;

`toGNUCommandLine` must be taken from `lib.cli`, it's also missing in the `lib` namespace.
