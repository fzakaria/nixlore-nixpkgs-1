From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/oauth2-proxy{,-nginx}:_renamed_from_oauth?= =?utf-8?q?2=5Fproxy,_also_renamed_the_servi=E2=80=A6?=
Date: Sun, 17 Dec 2023 08:39:42 +0000
Message-ID: <273233.rc1429073233@nixpkgs.nixlore.dev>
In-Reply-To: <273233.patch.a19b4b84b0db@nixpkgs.nixlore.dev>
References: <273233@nixpkgs.nixlore.dev> <273233.patch.a19b4b84b0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273233#discussion_r1429073233
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
> @@ -547,35 +545,37 @@ in
> [...]
>      };
> -
>    };
>  
> -  config = mkIf cfg.enable {
> +  imports = [
> +    (mkRenamedOptionModule [ "services" "oauth2_proxy" ] [ "services" "oauth2-proxy" ])
> +  ];

nonblocking:

It doesn't matter much, and I can't recall seeing any guidelines specifying the order of modules, but it feels a bit weird to put `imports` between `options` and `config`.

While looking through, I only found `nginx` that does it like this, and `postfix` which puts the imports on the bottom.
