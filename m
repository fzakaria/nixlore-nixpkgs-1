From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/davfs2: fix rfc42 conversion, make settings and extraConfig mutually exclusive, and other cleanup
Date: Thu, 11 Apr 2024 05:04:16 +0000
Message-ID: <302689.rc1560438514@nixpkgs.nixlore.dev>
In-Reply-To: <302689.rc1559041115@nixpkgs.nixlore.dev>
References: <302689@nixpkgs.nixlore.dev> <302689.rc1559041115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302689#discussion_r1560438514
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/davfs2.nix b/nixos/modules/services/network-filesystems/davfs2.nix
> @@ -1,61 +1,70 @@
> [...]
> +    else toString value;
> +
> +  configFile = pkgs.writeText "davfs2.conf" ''
> +    ${toINIWithGlobalSection {
> +      mkSectionName = escapeString;
> +      mkKeyValue = k: v: "${k} ${formatValue v}";
> +    } cfg.settings}
>      ${cfg.extraConfig}

On second thought, I'll keep it deprecated, but enforce using one or the other (`settings` or `extraConfig`).
