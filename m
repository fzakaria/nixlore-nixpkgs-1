From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/davfs2: fix rfc42 conversion, make settings and extraConfig mutually exclusive, and other cleanup
Date: Wed, 10 Apr 2024 08:16:44 +0000
Message-ID: <302689.rc1559041115@nixpkgs.nixlore.dev>
In-Reply-To: <302689.patch.a60e4033cad6@nixpkgs.nixlore.dev>
References: <302689@nixpkgs.nixlore.dev> <302689.patch.a60e4033cad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302689#discussion_r1559041115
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

The one question I have is how to handle this - it's wrong to simply append, as the config can end up in the wrong section. Should we simply remove this option?
