From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sat, 20 Jan 2024 09:50:37 +0000
Message-ID: <270727.rc1460335466@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408618264@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408618264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1460335466
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -62,6 +62,21 @@ let
>      ]) etc'}
>    '';
>  
> +  etcHardlinks = filter (f: f.mode != "symlink") etc';
> +
> +  build-composefs-dump = pkgs.runCommand "build-composefs-dump.py"

It looks like we aren't actually doing the checks in this derivation [anymore]?
