From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hylafaxplus: 7.0.9 -> 7.0.10, misc improvements (also module)
Date: Mon, 03 Feb 2025 20:17:27 +0000
Message-ID: <376418.rc1939970864@nixpkgs.nixlore.dev>
In-Reply-To: <376418.rc1938563205@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev> <376418.rc1938563205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418#discussion_r1939970864
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/systemd.nix b/nixos/modules/services/networking/hylafax/systemd.nix
> @@ -7,12 +7,30 @@
> [...]
>  
>    cfg = config.services.hylafax;
>    mapModems = lib.forEach (lib.attrValues cfg.modems);
>  
> +  mkSpoolCmd =
> +    prefix: program: posArg: options:
> +    let
> +      start = "${prefix}${pkgs.hylafaxplus}/spool/bin/${program}";

No, [this was discussed and rejected](https://github.com/NixOS/nixpkgs/pull/44496#pullrequestreview-143413521)
